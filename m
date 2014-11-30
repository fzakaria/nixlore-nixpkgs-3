From: "dontdieych" <dontdieych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to boot from usb stick made by unetbootin
Date: Sun, 30 Nov 2014 10:21:58 +0000
Message-ID: <5187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5187
X-GitHub-Login: dontdieych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Arch Linux
unetbootin 608-1
unetbootin 615.8a89df4-1
syslinux 6.03-2
qemu 2.1.2-1
```

It was actually two problem.
1. My BIOS(Mainboard) does not recognize usb stick properly. So there was just black blank screen.
   
   http://imgur.com/dYB28wR
2. I tried with another stick then it showed some error message.
   
   http://imgur.com/dYB28wR
   
   ```
   Failed to load COM32 file menu.c32
   
   boot:
   ```

First problem can be solved by either,
1. Use another stick
2. Make partition and format using `mkdiskimage` command from 'syslinux' package.
   
   http://git.kernel.org/cgit/boot/syslinux/syslinux.git/tree/doc/usbkey.txt
   http://ftp.knoppix.net/wiki/Bootable_USB_Key#Instructions
   
   ```
   mkdiskimage -4 /dev/sdX 0 64 32
   ```

Second problem can be solved by,

``` sh
cp /usr/lib/syslinux/bios/menu.c32 /path/to/mounted/usb/
cp /usr/lib/syslinux/bios/libutil.c32 /path/to/mounted/usb/
# don't forget `umount` or `sync` when experimenting `qemu-system-... /dev/sdb`.
```

http://www.ajopaul.com/2014/10/21/linux-usb-boot-disk-error-failed-to-load-com32-file-menu-c32/

I found similar problems on unetbootin's bug tracker. I've tried tested with last stable version(608) and git version(615.8a89df4).

https://bugs.launchpad.net/unetbootin?field.searchtext=menu.c32&search=Search&field.status%3Alist=NEW&field.status%3Alist=INCOMPLETE_WITH_RESPONSE&field.status%3Alist=INCOMPLETE_WITHOUT_RESPONSE&field.status%3Alist=CONFIRMED&field.status%3Alist=TRIAGED&field.status%3Alist=INPROGRESS&field.status%3Alist=FIXCOMMITTED&field.assignee=&field.bug_reporter=&field.omit_dupes=on&field.has_patch=&field.has_no_package=

I was curious why two sticks were recognized different by BIOS. I've found one flag different from each other.

```
% lsblk -o name,model,rm /dev/sdb /dev/sdc
NAME   MODEL            RM
sdb    MemoRive          1
└─sdb1                   1
sdc    Cruzer Blade      0
└─sdc1                   0
%
```

full output from `lsblk -O /dev/sdb /dev/sdc`

```
NAME   KNAME MAJ:MIN FSTYPE MOUNTPOINT LABEL UUID                                 PARTTYPE PARTLABEL PARTUUID                             PARTFLAGS  RA RO RM MODEL            SERIAL                SIZE STATE   OWNER GROUP MODE       ALIGNMENT MIN-IO OPT-IO PHY-SEC LOG-SEC ROTA SCHED RQ-SIZE TYPE DISC-ALN DISC-GRAN DISC-MAX DISC-ZERO WSAME WWN RAND PKNAME HCTL       TRAN  REV VENDOR
sdb    sdb     8:16                                                                                                                                 128  0  0 Cruzer Blade     200601650016A2931578  3.7G running root  disk  brw-rw----         0    512      0     512     512    1 cfq       128 disk        0        0B       0B         0    0B        1        11:0:0:0   usb  2.01 SanDisk
└─sdb1 sdb1    8:17  vfat                    84E7-110A                            0xc                1fa6d273-01                          0x80      128  0  0                                        3.7G         root  disk  brw-rw----         0    512      0     512     512    1 cfq       128 part        0        0B       0B         0    0B        1 sdb
sdc    sdc     8:32                                                                                                                                 128  0  1 MemoRive         C0831B3800F5          980M running root  disk  brw-rw----         0    512      0     512     512    1 cfq       128 disk        0        0B       0B         0    0B        1        12:0:0:0   usb  PMAP BMKT
└─sdc1 sdc1    8:33  vfat                    E3DB-80BA                            0xc                9fba50e6-01                          0x80      128  0  1                                        979M         root  disk  brw-rw----         0    512      0     512     512    1 cfq       128 part        0        0B       0B         0    0B        1 sdc
```

using `lsusb`. see 'bInterval'.

```
% lsusb                                                                                                           :(
  Bus 006 Device 003: ID 0781:5567 SanDisk Corp. Cruzer Blade
  Bus 006 Device 002: ID 13fe:1d00 Kingston Technology Company Inc. DataTraveler 2.0 1GB/4GB Flash Drive / Patriot Xporter 4GB Flash Drive
  Bus 006 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
  Bus 005 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
  Bus 004 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
  Bus 003 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
  Bus 002 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
  Bus 001 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
 % sudo lsusb -s 002 -v > MemoRive.txt
  can't get debug descriptor: Resource temporarily unavailable
 % sudo lsusb -s 003 -v > cruzer_blade.txt
  can't get debug descriptor: Resource temporarily unavailable
 % diff -ruN MemoRive.txt cruzer_blade.txt
```

``` diff
  --- MemoRive.txt        2014-11-30 18:50:57.829458524 +0900
  +++ cruzer_blade.txt    2014-11-30 18:51:12.796443096 +0900
  @@ -1,5 +1,5 @@

  -Bus 006 Device 002: ID 13fe:1d00 Kingston Technology Company Inc. DataTraveler 2.0 1GB/4GB Flash Drive / Patriot Xporter 4GB Flash Drive
  +Bus 006 Device 003: ID 0781:5567 SanDisk Corp. Cruzer Blade
  Device Descriptor:
  bLength                18
  bDescriptorType         1
  @@ -8,12 +8,12 @@
  bDeviceSubClass         0
  bDeviceProtocol         0
  bMaxPacketSize0        64
  -  idVendor           0x13fe Kingston Technology Company Inc.
  -  idProduct          0x1d00 DataTraveler 2.0 1GB/4GB Flash Drive / Patriot Xporter 4GB Flash Drive
  -  bcdDevice            1.00
  -  iManufacturer           1 BMKT
  -  iProduct                2 MemoRive
  -  iSerial                 3 C0831B3800F5
  +  idVendor           0x0781 SanDisk Corp.
  +  idProduct          0x5567 Cruzer Blade
  +  bcdDevice            2.01
  +  iManufacturer           1 SanDisk
  +  iProduct                2 Cruzer Blade
  +  iSerial                 3 200601650016A2931578
  bNumConfigurations      1
  Configuration Descriptor:
  bLength                 9
  @@ -54,7 +54,7 @@
  Synch Type               None
  Usage Type               Data
  wMaxPacketSize     0x0200  1x 512 bytes
  -        bInterval               0
  +        bInterval               1
  Device Qualifier (for other device speed):
  bLength                10
  bDescriptorType         6
```

I've searching with 'RM' - REMOVABLE flag and 'bInterval'. But cannot understand easily.

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5187
