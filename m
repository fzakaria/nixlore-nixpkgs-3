From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc: Actually fix partitioning instructions.
Date: Mon, 08 Oct 2018 00:17:51 +0000
Message-ID: <48025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48025
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous tentative to the fix got the order mixed up a bit. This
new fix has been re-verified to get them in the good order as per the
instructions in the following chapters.

* * *

First of all: sorry. Next: it's *hard* trying to write something like that when you automatically fix the wrong inputs in your head! I was not seeing "/dev/sda1", but "the root partition".

The issue was pointed out to me in private by a friend trying NixOS and following the instructions.

This'll need to be backported.

* * *

The instructions are verified on qemu with a 100GiB disk.

Now, take a moment and check where the guide wants to create the root filesystem and swap:

 * `# mkfs.ext4 -L nixos /dev/sda1`
 * `# mkswap -L swap /dev/sda2`

I am verifying that in the next output the vda1 and vda2 partitions are sized as expected.

###### MBR

```
[root@nixos:~]# parted /dev/vda -- mklabel msdos
Information: You may need to update /etc/fstab.

[root@nixos:~]# parted /dev/vda -- mkpart primary 1MiB -8GiB
Information: You may need to update /etc/fstab.

                                                                          
[root@nixos:~]# parted /dev/vda -- mkpart primary linux-swap -8GiB -1s
Information: You may need to update /etc/fstab.

[root@nixos:~]# fdisk -l /dev/vda
Disk /dev/vda: 100 GiB, 107374182400 bytes, 209715200 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0x0cadb97f

Device     Boot     Start       End   Sectors Size Id Type
/dev/vda1            2048 192937983 192935936  92G 83 Linux
/dev/vda2       192937984 209715199  16777216   8G 82 Linux swap / Solaris
```

###### GPT

```
[root@nixos:~]# parted /dev/vda -- mklabel gpt
Information: You may need to update /etc/fstab.

                                                                          
[root@nixos:~]# parted /dev/vda -- mkpart primary 512MiB -8GiB
Information: You may need to update /etc/fstab.

                                                                          
[root@nixos:~]# parted /dev/vda -- mkpart primary linux-swap -8GiB -1MiB
Information: You may need to update /etc/fstab.

                                                                          
[root@nixos:~]# parted /dev/vda -- mkpart ESP fat32 1MiB 512MiB
Information: You may need to update /etc/fstab.

                                                                          
[root@nixos:~]# parted /dev/vda -- set 3 boot on
Information: You may need to update /etc/fstab.

                                                                          
[root@nixos:~]# fdisk -l /dev/vda
Disk /dev/vda: 100 GiB, 107374182400 bytes, 209715200 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: gpt
Disk identifier: 5860F00D-3FE1-4945-8FB4-0C76A1DB23B3

Device         Start       End   Sectors  Size Type
/dev/vda1    1048576 192937983 191889408 91.5G Linux filesystem
/dev/vda2  192937984 209713151  16775168    8G Linux swap
/dev/vda3       2048   1048575   1046528  511M EFI System

Partition table entries are not in disk order.
```

* * *

###### What was done

 * ✔️ `make format` on the installing.xml file
 * ✔️ building the documentation
 * ✔️ **[Rendered here](https://stuff.samueldr.com/tmp-manual/index.html#sec-installation-partitioning)**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48025
base-commit: b5f43fa04e0f291f83745b1d7592fd037c211d67
