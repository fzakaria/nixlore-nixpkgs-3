From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Tue, 09 Jul 2019 22:24:41 +0000
Message-ID: <22014.c509832480@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-509832480
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: Alright, it seems like U-Boot won't boot off ext4, I just had to add a /boot vfat partition and it boots fine.

To add some precision, the raspberry pi firmware files, and what they boot, have to be on a FAT32 partition. When the Raspberry Pi is used in conjunction with U-Boot, this means that U-Boot has to be on the FAT32 partition.

U-Boot itself will look at and boot ext4 partitions, [as long as the partition is marked as bootable](https://nixos.wiki/wiki/NixOS_on_ARM#Disable_use_of_.2Fboot_partition).

Ref for the Raspberry Pi boot flow

 * https://www.raspberrypi.org/documentation/hardware/raspberrypi/bootmodes/bootflow.md
