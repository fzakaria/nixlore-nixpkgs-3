From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install NixOS on Thinkpad x1 carbon
Date: Thu, 13 Oct 2016 13:27:42 +0000
Message-ID: <19440.c253512631@nixpkgs.nixlore.dev>
In-Reply-To: <19440@nixpkgs.nixlore.dev>
References: <19440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19440#issuecomment-253512631
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what my partition table looks like:

```
~> sudo fdisk /dev/sda

Welcome to fdisk (util-linux 2.28.1).
Changes will remain in memory only, until you decide to write them.
Be careful before using the write command.


Command (m for help): p
Disk /dev/sda: 238.5 GiB, 256060514304 bytes, 500118192 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 4096 bytes
I/O size (minimum/optimal): 4096 bytes / 4096 bytes
Disklabel type: gpt
Disk identifier: AC6774C6-5EDA-4C30-BF95-67943D6F76B5

Device         Start       End   Sectors   Size Type
/dev/sda1       2048   4196351   4194304     2G EFI System
/dev/sda2    4196352   8390655   4194304     2G Linux swap
/dev/sda3    8390656 218105855 209715200   100G Linux filesystem
/dev/sda4  218105856 500118158 282012303 134.5G Linux filesystem
```

And my mount points

```
~> mount |grep sda|sort
/dev/sda1 on /boot type vfat (rw,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro)
/dev/sda3 on /nix/store type btrfs (ro,noatime,compress=lzo,ssd,discard,space_cache,commit=120,subvolid=257,subvol=/nixos/nix/store)
/dev/sda3 on / type btrfs (rw,noatime,compress=lzo,ssd,discard,space_cache,commit=120,subvolid=257,subvol=/nixos)
/dev/sda4 on /home type btrfs (rw,noatime,compress=lzo,ssd,discard,space_cache,commit=120,subvolid=257,subvol=/home)
```

This is my config:
https://github.com/NeQuissimus/DevSetup/blob/master/ux305c.nix
