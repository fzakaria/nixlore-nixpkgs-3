From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 10 Jan 2019 17:36:18 +0000
Message-ID: <22014.c453185214@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-453185214
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr thanks for offering your help, I now have somehow got USB boot to work. Unfortunately I do not know exactly what I did that made it work. But  what I have now and that works is the following boot layout:

- `/dev/sda1`: vfat with bootable flag set
- `/dev/sda2`: ext4 with bootable flag set
- sda2 mounted at `/`
- `/boot/` on the ext4 partition, with contents `/boot/extlinux` and `/boot/nixos`.
- sda1 unmounted but with contents
  ```
  bootcode.bin
  config.txt
  fixup_cd.dat
  fixup.dat
  fixup_db.dat
  fixup_x.dat
  start_cd.elf
  start_db.elf
  start.elf
  start_x.elf
  u-boot-rpi3.bin
  ```
  (Note that I removed the extlinux and nixos folders from sda1. I do not know whether this mattered.)

To get to the above stage without using an SD-card I had to do a lot of trial and error to get NixOS booting. In my case, I could boot from time to time when I had a USB keyboard plugged in. With only the USB stick plugged in (and sometimes with more devices plugged in) all I got was the same error message and result as @samueldr mentions above: "unable to get device descriptor (error -110)".

Here are some links that helped me get this to work:

- https://nixos.wiki/wiki/NixOS_on_ARM#Disable_use_of_.2Fboot_partition
- https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-290152982
- https://github.com/NixOS/nixpkgs/issues/51924
