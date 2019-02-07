From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Manual is wrong. How to install?
Date: Thu, 07 Feb 2019 23:59:53 +0000
Message-ID: <55332.c461641426@nixpkgs.nixlore.dev>
In-Reply-To: <55332@nixpkgs.nixlore.dev>
References: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332#issuecomment-461641426
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is no `/sys/firmware/efi` and `boot.loader.systemd-boot.enable` was not generated, then you have probably booted the installer in BIOS mode. `boot.loader.efi.canTouchEfiVariables` will have no effect because EFI variables do not exist in this mode. To boot in EFI mode, you can try one of these:
> 
>     * after powering on, press a key to choose the boot device (some motherboards show two entries for the installer, one BIOS and one EFI)
> 
>     * enter system setup and disable BIOS boot, legacy boot, legacy boot compatibility etc.
> 
>     * wipe BIOS boot record on the installer: ` dd if=/dev/zero of=/dev/_?_ bs=446 count=1`: https://unix.stackexchange.com/a/71390/182445

This is not the case.

The installer's boot menu only shows these options:
```
NixOS 18.09.blahblahblah Installer
NixOS 18.09.blahblahblah Installer (nomodeset)
NixOS 18.09.blahblahblah Installer (copytoram)
NixOS 18.09.blahblahblah Installer (debug)
Memtest86+
```

There is no mention of BIOS reverse-compatibility in the motherboard UEFI or the [manual](http://asrock.pc.cdn.bitgravity.com/Manual/Z170M%20Pro4S.pdf). *Correction: The manual mentions CSM (Compatibility Support Module), but this option was removed in the updated UEFI.

I have internal 3 SSD's and 1 internal HDD, and 1 external HDD connected to my computer. I have been loading ISO's onto one of the SSDs, then installing to another SSD.

As an experiment, I booted up the install ISO again and re-ran `nixos-generate-config` in a new folder (`mkdir /test`) and I got yet a result that matched my first (it's truncated for simplicity):
```
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  # boot.loader.grub.efiSupport = true;
  # boot.loader.grub.efiInstallAsRemovable = true;
  # boot.loader.efi.efiSysMountPoint = "/boot/efi";
  # Define on which hard drive you want to install Grub.
  # boot.loader.grub.device = "/dev/sda"; # or "nodev" for efi only
```
