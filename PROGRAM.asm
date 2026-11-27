.data
start:        .asciiz "Entre les 3 Notes: \n"
arch:         .asciiz "Architecture des ordinateurs: "
programation: .asciiz "Programmation: "
math:         .asciiz "Mathematiques: "
moyenne:         .asciiz "\nMoyenne : "
maximun:         .asciiz "\nMeilleure note : "
minimun:         .asciiz "\nNote minimale : "
Admis:         .asciiz "\nAdmis  "
Ajourne:         .asciiz "\nAjourne "
trois: .float 3.0
vin: .float 20.0
zero:         .float 0.0 
dix:         .float 10.0 

prompts:      .word arch, programation, math 
array:        .float 0.0, 0.0, 0.0             

.text
main:

li $v0,4
la $a0,start
syscall

li $9,0
li $10,2
la $11,array
la $12,prompts

#load inputs to float array 
loop:
 bgt $9,$10 affichage

 li $v0,4
 lw $a0,0($12)
 syscall

 li $v0,6 #input is on $f0
 syscall 

 l.s $f5,vin
 l.s $f6,zero
 #Intern loop so I can make notes between 0 and 20
 internLopp :
    c.lt.s $f5,$f0 
    bc1t loop
    c.eq.s $f6,$f0
    bc1t loop
 s.s $f0,0($11)
 addi $11,$11,4
 addi $9,$9,1
 addi $12,$12,4
 b loop

affichage:
  la $11,array

  l.s $f1,0($11)
  l.s $f2,4($11)
  l.s $f3,8($11)     

  #la moyenne des notes
  add.s $f12,$f1,$f2
  add.s $f12,$f12,$f3
  l.s $f4,trois
  div.s $f12,$f12,$f4
  
  li $v0,4
  la $a0,moyenne
  syscall

  li $v0,2
  syscall
  mov.s $f4,$f12 #save moyenne in safe registre so I can use it later on Résultat de l'étudiant 

  #la note maximal
  mov.s $f12,$f1
  c.lt.s $f12,$f2
  bc1f checkf3
  mov.s $f12,$f2
  checkf3:
     c.lt.s $f12,$f3
     bc1f printMaximun
     mov.s $f12,$f3
  printMaximun:
     li $v0,4
     la $a0,maximun
     syscall
   
     li $v0,2
     syscall

  #la note minimal
  mov.s $f12,$f1
  c.lt.s $f2,$f12
  bc1f checkf3ifmin
  mov.s $f12,$f2
  checkf3ifmin:
     c.lt.s $f3,$f12
     bc1f printMinimun
     mov.s $f12,$f3
  printMinimun:
     li $v0,4
     la $a0,minimun
     syscall
   
     li $v0,2
     syscall
  #Résultat de l'étudiant 
  l.s $f5,dix

#le cas pour la moyenne = 10
  c.eq.s $f4,$f5
  bc1t printAdmis

  c.le.s $f4,$f5
  bc1t printAjourne
  #le cas pour la moyenne > 10
  li $v0,4
  la $a0,Admis
  syscall
  j Fin
  #le cas pour la moyenne < 10
  printAjourne:
    li $v0,4
    la $a0,Ajourne
    syscall
    j Fin
  printAdmis:
    li $v0,4
    la $a0,Admis
    syscall


Fin:
 li $v0,10
 syscall