From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub from release-19.09 fails to load on Dell XPS 7390 Developer Edition; grub from master works
Date: Wed, 06 Nov 2019 20:39:41 +0000
Message-ID: <72936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72936
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

(Note: I've assigned this to myself since I'm still trying to find a solution. I have a work-around using Ubuntu's `grub-mkimage`.)

Booting from a NixOS live CD fails on my Dell XPS 7390 Developer Edition, but works on my old Thinkpad.

I have found a work-around: in the Ubuntu installation that comes with the laptop, I ran the following command to generate a new grub image:

    sudo grub-mkimage -o fromub.efi -p /EFI/boot -O x86_64-efi fat iso9660 part_gpt part_msdos normal boot linux configfile loopback chain halt efifwsetup efi_gop ls search search_label search_fs_uuid search_fs_file gfxmenu gfxterm gfxterm_background gfxterm_menu test all_video loadenv exfat ext2 ntfs btrfs hfsplus udf videoinfo png echo serial

I told the bios to boot from "fromub.efi", and I saw the grub menu and was able to successfully boot into the NixOS installer.

PopOS seems to have the same issue: https://github.com/pop-os/pop/issues/730


**To Reproduce**
1. I downloaded the "minimal installation CD" from [here](https://releases.nixos.org/nixos/19.09/nixos-19.09.1019.c5aabb0d603/nixos-minimal-19.09.1019.c5aabb0d603-x86_64-linux.iso) (linked from the [Getting NixOS 19.09 page](https://nixos.org/nixos/download.html)), and flashed it to a USB stick using dd.

2. I inserted the USB into my laptop (using a USB A-to-C adapter), turned it on, pressed F12 to tell the BIOS I wanted to choose a different boot device.

3. Two different boot options appear for the USB stick (probably because it has two partitions). I click one of them (I tried both with the same result).

4. I see an empty screen with a "dell" logo in the middle and a text cursor in the upper-left corner.

**Expected behavior**
The Grub menu appears, showing NixOS boot options.

**My next steps**
1. Running `grub-mkimage --version` on the Ubuntu 18.04 installation I used to work around the problem shows 2.02-2ubuntu8.13, and I think NixOS 19.09 has 2.02.  I think I'll try the latest Grub version on NixOS, and if that doesn't work, look into whether there's anything special about Ubuntu's version of Grub.

2. It might be unrelated to the grub version. I might try my workaround using the grub-mkimage I already have on nixos 19.09, and see whether that works as well as the Ubuntu workaround.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72936
