From: "desttinghim" <desttinghim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Fri, 21 Jun 2024 18:55:45 +0000
Message-ID: <19154.c2183292086@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-2183292086
X-GitHub-Login: desttinghim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chiming in to say that k3b still seems to be broken by default. It works if I run K3b as root, but that's far from ideal.

K3b debug log output
```
Devices
-----------------------
hp DVD-RAM GH40L RB0A (/dev/sr0, CD-R, CD-RW, CD-ROM, DVD-ROM, DVD-R, DVD-RW, DVD-R DL, DVD+R, DVD+RW, DVD+R DL) [DVD-ROM, DVD-R Sequential, DVD-R Dual Layer Sequential, DVD-R Dual Layer Jump, DVD-RAM, DVD-RW Restricted Overwrite, DVD-RW Sequential, DVD+RW, DVD+R, DVD+R Dual Layer, CD-ROM, CD-R, CD-RW] [SAO, TAO, RAW, SAO/R96P, SAO/R96R, RAW/R96R, Restricted Overwrite, Layer Jump] [%7]

System
-----------------------
K3b Version: 23.8.5
KDE Version: 5.116.0
Qt Version:  5.15.12
Kernel:      6.6.32

Used versions
-----------------------
cdrecord: 3.2a09

cdrecord
-----------------------
cdrecord: Operation not permitted. Warning: Cannot raise RLIMIT_MEMLOCK limits.
cdrecord: Cannot allocate memory. WARNING: Cannot do mlockall(2).
cdrecord: WARNING: This causes a high risk for buffer underruns.
cdrecord: Operation not permitted. WARNING: Cannot set RR-scheduler.
cdrecord: Permission denied. WARNING: Cannot set priority using setpriority().
cdrecord: WARNING: This causes a high risk for buffer underruns.
cdrecord: Insufficient 'file read' privileges. You will not be able to open all needed devices.
cdrecord: Insufficient 'file write' privileges. You will not be able to open all needed devices.
cdrecord: Insufficient 'device' privileges. You may not be able to send all needed SCSI commands, this my cause various unexplainable problems.
cdrecord: Insufficient 'memlock' privileges. You may get buffer underruns.
cdrecord: Insufficient 'priocntl' privileges. You may get buffer underruns.
cdrecord: Insufficient 'network' privileges. You will not be able to do remote SCSI.
scsidev: '/dev/sr0'
devname: '/dev/sr0'
scsibus: -2 target: -2 lun: -2
Warning: Open by 'devname' is unintentional and not supported.
Linux sg driver version: 3.5.27
SCSI buffer size: 64512
Text len: 2160
Cdrecord-ProDVD-ProBD-Clone 3.02a09 (x86_64-pc-linux-gnu) Copyright (C) 1995-2016 Joerg Schilling
TOC Type: 0 = CD-DA
Using libscg version 'schily-0.9'.
Driveropts: 'burnfree'
atapi: 1
Device type    : Removable CD-ROM
Version        : 5
Response Format: 2
Capabilities   : 
Vendor_info    : 'hp      '
Identifikation : 'DVD-RAM GH40L   '
Revision       : 'RB0A'
Device seems to be: Generic mmc2 DVD-R/DVD-RW/DVD-RAM.
Current: CD-R
Profile: DVD-RAM 
Profile: DVD-R sequential recording 
Profile: DVD-R/DL sequential recording 
Profile: DVD-R/DL layer jump recording 
Profile: DVD-RW sequential recording 
Profile: DVD-RW restricted overwrite 
Profile: DVD+RW 
Profile: DVD+R 
Profile: DVD+R/DL 
Profile: DVD-ROM 
Profile: CD-R (current)
Profile: CD-RW 
Profile: CD-ROM 
Profile: Removable Disk 
Using generic SCSI-3/mmc   CD-R/CD-RW driver (mmc_cdr).
Driver flags   : MMC-3 SWABAUDIO BURNFREE 
Supported modes: TAO PACKET SAO SAO/R96P SAO/R96R RAW/R96R LAYER_JUMP
Drive buf size : 1053696 = 1029 KB
Drive pbuf size: 1966080 = 1920 KB
Drive DMA Speed: 16087 kB/s 91x CD 11x DVD 3x BD
FIFO size      : 4194304 = 4096 KB
cdrecord: Operation not permitted. rezero unit: scsi sendcmd: fatal error
CDB:  01 00 00 00 00 00
cdrecord: Operation not permitted. Cannot send SCSI cmd via ioctl.
cdrecord: Operation not permitted. Cannot open or use SCSI driver.
cdrecord: For possible targets try 'cdrecord -scanbus'. Make sure you are root.
cdrecord: For possible transport specifiers try 'cdrecord dev=help'.
pregap1: -1
Track 01: audio   11 MB (01:10.42) no preemp swab copy
Track 02: audio   12 MB (01:15.69) no preemp swab copy
Track 03: audio   14 MB (01:25.00) no preemp swab copy
Track 04: audio    7 MB (00:46.41) no preemp swab copy
Track 05: audio   24 MB (02:24.29) no preemp swab copy
Track 06: audio   20 MB (01:59.00) no preemp swab copy
Track 07: audio    8 MB (00:47.80) no preemp swab copy
Track 08: audio   20 MB (02:00.76) no preemp swab copy
Track 09: audio   18 MB (01:50.02) no preemp swab copy
Track 10: audio   22 MB (02:13.00) no preemp swab copy
Track 11: audio    7 MB (00:44.00) no preemp swab copy
Track 12: audio   22 MB (02:11.10) no preemp swab copy
Track 13: audio   17 MB (01:42.00) no preemp swab copy
Track 14: audio   20 MB (02:01.61) no preemp swab copy
Track 15: audio   17 MB (01:43.42) no preemp swab copy
Track 16: audio   16 MB (01:36.09) no preemp swab copy
Track 17: audio    8 MB (00:48.50) no preemp swab copy
Track 18: audio   20 MB (02:02.89) no preemp swab copy
Track 19: audio   20 MB (01:59.00) no preemp swab copy
Track 20: audio   15 MB (01:32.77) no preemp swab copy
Track 21: audio   19 MB (01:55.80) no preemp swab copy
Track 22: audio   16 MB (01:37.29) no preemp swab copy
Track 23: audio   21 MB (02:10.29) no preemp swab copy
Track 24: audio   20 MB (02:04.78) no preemp swab copy
Track 25: audio   15 MB (01:32.97) no preemp swab copy
Track 26: audio   19 MB (01:56.00) no preemp swab copy
Track 27: audio   20 MB (02:02.82) no preemp swab copy
Track 28: audio   19 MB (01:54.76) no preemp swab copy
Track 29: audio   85 MB (08:28.50) no preemp swab copy
Total size:      564 MB (55:57.06) = 251780 sectors
Lout start:      565 MB (55:59/05) = 251780 sectors

cdrecord command:
-----------------------
/nix/store/fqs9jx9v1py5vw8jg25z9kkf79h87cf6-cdrtools-3.02a09/bin/cdrecord -v gracetime=2 dev=/dev/sr0 speed=40 -sao driveropts=burnfree textfile=/tmp/k3b.UgjQcy -useinfo -audio /home/desttinghim/Videos/k3b_audio_0_01.inf /home/desttinghim/Videos/k3b_audio_0_02.inf /home/desttinghim/Videos/k3b_audio_0_03.inf /home/desttinghim/Videos/k3b_audio_0_04.inf /home/desttinghim/Videos/k3b_audio_0_05.inf /home/desttinghim/Videos/k3b_audio_0_06.inf /home/desttinghim/Videos/k3b_audio_0_07.inf /home/desttinghim/Videos/k3b_audio_0_08.inf /home/desttinghim/Videos/k3b_audio_0_09.inf /home/desttinghim/Videos/k3b_audio_0_10.inf /home/desttinghim/Videos/k3b_audio_0_11.inf /home/desttinghim/Videos/k3b_audio_0_12.inf /home/desttinghim/Videos/k3b_audio_0_13.inf /home/desttinghim/Videos/k3b_audio_0_14.inf /home/desttinghim/Videos/k3b_audio_0_15.inf /home/desttinghim/Videos/k3b_audio_0_16.inf /home/desttinghim/Videos/k3b_audio_0_17.inf /home/desttinghim/Videos/k3b_audio_0_18.inf /home/desttinghim/Videos/k3b_audio_0_19.inf /home/desttinghim/Videos/k3b_audio_0_20.inf /home/desttinghim/Videos/k3b_audio_0_21.inf /home/desttinghim/Videos/k3b_audio_0_22.inf /home/desttinghim/Videos/k3b_audio_0_23.inf /home/desttinghim/Videos/k3b_audio_0_24.inf /home/desttinghim/Videos/k3b_audio_0_25.inf /home/desttinghim/Videos/k3b_audio_0_26.inf /home/desttinghim/Videos/k3b_audio_0_27.inf /home/desttinghim/Videos/k3b_audio_0_28.inf /home/desttinghim/Videos/k3b_audio_0_29.inf

```
