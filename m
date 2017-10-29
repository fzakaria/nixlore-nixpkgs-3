From: "KaiLemke" <KaiLemke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: booting from luks drive fails with latest kernel
Date: Sun, 29 Oct 2017 20:48:18 +0000
Message-ID: <30940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30940
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


[configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/1425477/configuration.nix.txt)
## Issue description

With `boot.kernelPackages = pkgs.linuxPackages_latest;` it seems to be quite impossible to decrypt an aes-xts-plain64 luksFormated LVM partition in stage 1.

It fails with the message 

> failed to decrypt [...] please check that your kernel supports aes-xts-plain64

With the 4.9 kernel it is no problem even without adding modules for stage 1.

Background, why I need latest kernel is, that I would like to test [btrfs](https://btrfs.wiki.kernel.org/index.php/Main_Page) in this setup.

### Steps to reproduce

1. create live-usb with NixOS-17.09 and the minimal-new-kernel image and boot it
1. partition hdd: sda1 = linux, sda2 = lvm
1. `cryptsetup -v -y /dev/sda2 lvm`
1. setup lvm: lvs are swap and root:ext4 and setup sda1:ext4
1. `mount /dev/mapper/vg-root /mnt; mount /dev/sda1 /mnt/boot`
1. `nixos-generate-hardware-configuration --root /mnt`
1. copy attached configuration.nix
1. reboot



## Technical details

* System: NixOS-17.09 linux-4.13
* Nixpkgs version: commit 56b9886b959e5db24a3a8a5beaaf427a00a03743

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30940
