From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 01:28:57 +0000
Message-ID: <47697.r161417674@nixpkgs.nixlore.dev>
In-Reply-To: <47697@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#pullrequestreview-161417674
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

mbr:

```
[nix-shell:~]$ du -h ./rootdisk
16G	./rootdisk

[nix-shell:~]$ parted ./rootdisk -- mklabel msdos
WARNING: You are not superuser.  Watch out for permissions.

[nix-shell:~]$ parted ./rootdisk -- mkpart primary linux-swap 1M 8GiB
WARNING: You are not superuser.  Watch out for permissions.

[nix-shell:~]$ parted ./rootdisk -- mkpart primary 8GiB -1s
WARNING: You are not superuser.  Watch out for permissions.

[nix-shell:~]$ fdisk ./rootdisk 

Welcome to fdisk (util-linux 2.32.1).
Changes will remain in memory only, until you decide to write them.
Be careful before using the write command.


Command (m for help): p
Disk ./rootdisk: 15.6 GiB, 16777216000 bytes, 32768000 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0xd8b64975

Device      Boot    Start      End  Sectors  Size Id Type
./rootdisk1          2048 16777215 16775168    8G 82 Linux swap / Solaris
./rootdisk2      16777216 32767999 15990784  7.6G 83 Linux
```

gpt

```
[nix-shell:~]$ du -h ./rootdisk
16G	./rootdisk

[nix-shell:~]$ parted ./rootdisk -- mklabel gpt
WARNING: You are not superuser.  Watch out for permissions.
Warning: The existing disk label on /home/grahamc/rootdisk will be destroyed and all data on this disk will be lost. Do you want to continue?
Yes/No? yes                                                               

[nix-shell:~]$ parted ./rootdisk -- mkpart primary linux-swap 512MiB 8.5GiB
WARNING: You are not superuser.  Watch out for permissions.

[nix-shell:~]$ parted ./rootdisk -- mkpart primary 8.5GiB -1MiB
WARNING: You are not superuser.  Watch out for permissions.

[nix-shell:~]$ parted ./rootdisk -- mkpart ESP fat32 1M 512MiB
WARNING: You are not superuser.  Watch out for permissions.

[nix-shell:~]$ parted ./rootdisk  -- set 3 boot on
WARNING: You are not superuser.  Watch out for permissions.

[nix-shell:~]$ fdisk ./rootdisk 

Welcome to fdisk (util-linux 2.32.1).
Changes will remain in memory only, until you decide to write them.
Be careful before using the write command.


Command (m for help): p
Disk ./rootdisk: 15.6 GiB, 16777216000 bytes, 32768000 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: gpt
Disk identifier: 3C1902C9-0C36-46F2-A948-DFEFD173ED86

Device         Start      End  Sectors  Size Type
./rootdisk1  1048576 17825791 16777216    8G Linux swap
./rootdisk2 17825792 32765951 14940160  7.1G Linux filesystem
./rootdisk3     2048  1048575  1046528  511M EFI System

Partition table entries are not in disk order.
```

^ this bit about being not in order seems like another reason to just go ahead and make /boot first.

No blocking comments. Way to go, Samuel, this is a huge improvement. +1

Reviewed-by: grahamc <grahamc@users.noreply.github.com>
