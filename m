From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 22 Feb 2021 16:54:41 +0000
Message-ID: <63720.c783516274@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-783516274
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LucaFulchir I also had some trouble with GPT at first, until I figured out what partition type to use.

My first partition is a 2 GB `/boot` filesystem formatted using `mkfs.vfat` which contains the firmware files, config.txt, initrd and kernel. My second partition contains the root filesystem (formatted with ext4).

This is what my partitions look like under fdisk:
```
Disk /dev/sda: 465.76 GiB, 500107862016 bytes, 976773168 sectors
Disk model: SSD 850 EVO 500G
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 33553920 bytes
Disklabel type: gpt

Device       Start       End   Sectors   Size Type
/dev/sda1     2048   4196351   4194304     2G EFI System
/dev/sda2  4196352 976773134 972576783 463.8G Linux filesystem

Command (m for help): i
Partition number (1,2, default 2): 1

         Device: /dev/sda1
          Start: 2048
            End: 4196351
        Sectors: 4194304
           Size: 2G
           Type: EFI System
      Type-UUID: C12A7328-F81F-11D2-BA4B-00A0C93EC93B
           Name: EFI system partition

Command (m for help): i
Partition number (1,2, default 2): 2

         Device: /dev/sda2
          Start: 4196352
            End: 976773134
        Sectors: 972576783
           Size: 463.8G
           Type: Linux filesystem
      Type-UUID: 0FC63DAF-8483-4772-8E79-3D69D8477DE4
           Name: Linux filesystem

```
Under gdisk:
```
Partition table scan:
  MBR: protective
  BSD: not present
  APM: not present
  GPT: present

Found valid GPT with protective MBR; using GPT.

Command (? for help): p
Disk /dev/sda: 976773168 sectors, 465.8 GiB
Model: SSD 850 EVO 500G
Sector size (logical/physical): 512/512 bytes
Partition table holds up to 128 entries
Main partition table begins at sector 2 and ends at sector 33
First usable sector is 34, last usable sector is 976773134
Partitions will be aligned on 2048-sector boundaries
Total free space is 2014 sectors (1007.0 KiB)

Number  Start (sector)    End (sector)  Size       Code  Name
   1            2048         4196351   2.0 GiB     EF00  EFI system partition
   2         4196352       976773134   463.8 GiB   8300  Linux filesystem

Command (? for help): i
Partition number (1-2): 1
Partition GUID code: C12A7328-F81F-11D2-BA4B-00A0C93EC93B (EFI system partition)
First sector: 2048 (at 1024.0 KiB)
Last sector: 4196351 (at 2.0 GiB)
Partition size: 4194304 sectors (2.0 GiB)
Attribute flags: 0000000000000000
Partition name: 'EFI system partition'

Command (? for help): i
Partition number (1-2): 2
Partition GUID code: 0FC63DAF-8483-4772-8E79-3D69D8477DE4 (Linux filesystem)
First sector: 4196352 (at 2.0 GiB)
Last sector: 976773134 (at 465.8 GiB)
Partition size: 972576783 sectors (463.8 GiB)
Attribute flags: 0000000000000000
Partition name: 'Linux filesystem'
```

I'm not sure if the /boot partition has to be the first one, I don't remember exactly how boot works on the Raspberry Pi.
Pay attention especially to the partition type (EFI system partition / EF00).
You may also have to upgrade the RPI's EEPROM with `rpi-eeprom-update -a` for this to work (possibly even with a raspberry pi firmware package from nixos-unstable?), I'm not sure about that either.
Note, however, that I'm not using u-boot, so I'm not sure if this will work for you.
