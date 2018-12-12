From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Put kernel and initrd on ext4 in ARM images
Date: Wed, 12 Dec 2018 23:52:05 +0000
Message-ID: <51924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51924
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As described in https://nixos.wiki/wiki/NixOS_on_ARM#Disable_use_of_.2Fboot_partition , it is not necessary to have the kernel on the FAT partition as u-boot can read from ext4.

@dezgeg said, "In retrospect, actually mounting the FAT partition at /boot was a bad idea... U-Boot can load the kernel+initrd+etc. just fine from the ext4 partition" - https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-290152982

Note that we should keep the FAT partition, just reduce its usage. it is required for at least the raspberry pi: https://www.raspberrypi.org/documentation/hardware/raspberrypi/bootmodes/bootflow.md

So /boot/extlinux and /boot/nixos should be on ext4, /boot/*.{elf,bin,dat,txt} should stay in a FAT partition. Should we mount this fat partition at some point like `/boot/fat`?

@samueldr @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51924
