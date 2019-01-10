From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 10 Jan 2019 23:20:16 +0000
Message-ID: <22014.c453297115@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-453297115
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The raspberry pi booting process ignores the "Boot" flag1. [The official documentation](https://www.raspberrypi.org/documentation/hardware/raspberrypi/bootmodes/bootflow.md) does not go in details about the partitions, the only details are:

> It is no longer necessary for the first partition to be the FAT partition, as the MSD boot will continue to search for a FAT partition beyond the first one.
> The boot ROM also now supports GUID partitioning and has been tested with hard drives partitioned using Mac, Windows, and Linux.

So basically, first FAT partition with bootcode.bin(?)2 is used. In our case, this boots `u-boot`.

Finally, [The wiki section about disabling the use of the FAT partition for /boot](https://nixos.wiki/wiki/NixOS_on_ARM#Disable_use_of_.2Fboot_partition), describes the process this way:

> Use fdisk or cfdisk to remove the bootable flag from the FAT32 partition, and set it for the ext4 partition

In the sample, it shows the original, then the updated partition table, where at each point only one of the partitions has the "Boot" flag set.

* * *

1. It is not defined as ignoring the "Boot" flag, but it is neither defined as checking for its presence in the documentation.
2. I am unsure about the "with bootcode.bin". The text makes it hard to know for sure whether it stops at the first FAT partition it finds, or goes through all FAT partitions.
