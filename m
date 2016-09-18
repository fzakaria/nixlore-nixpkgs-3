From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: update default to use grub for UEFI as well
Date: Sun, 18 Sep 2016 15:22:20 +0000
Message-ID: <18731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18731
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also updates & beefs up UEFI installation instructions to close #9096

Currently we default to systemd-boot (previously gumniboot) when the
installation device (on which nixos-generate-config typically runs) is
booted in UEFI mode, and we default to GRUB when the device is booted
in BIOS mode.

This patch attempts to unify the two branches by using GRUB in both
cases. The advantages are:
- Consistency between the two cases
- GRUB can create disks that are bootable in both UEFI and BIOS mode
- GRUB can install itself on a UEFI device while booted in BIOS mode
  (using efiInstallAsRemovable to avoid touching EFI vars)

For systems booted in UEFI mode, it will generate this config:

``` nix
{
  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;

  # Define which hard drive you want to install GRUB on for BIOS/legacy mode
  # booting (use "nodev" if you don't care to support legacy mode)
  boot.loader.grub.device = "nodev";

  boot.loader.grub.efiSupport = true;
  boot.loader.grub.efiInstallAsRemovable = false;
  boot.loader.efi.canTouchEfiVariables = true;
  # boot.loader.efi.efiSysMountPoint = "/boot/efi";
}
```

For systems booted in BIOS mode, it will generate this:

``` nix
{  
  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;

  # Define which hard drive you want to install GRUB on for BIOS/legacy mode
  # booting (use "nodev" if you don't care to support legacy mode)
  # boot.loader.grub.device = "/dev/sda";

  # The following options are only useful if you want to support EFI booting
  # boot.loader.grub.efiSupport = true;
  # boot.loader.grub.efiInstallAsRemovable = true;
  # boot.loader.efi.canTouchEfiVariables = false;
  # boot.loader.efi.efiSysMountPoint = "/boot/efi";
}
```

The manual post-patch looks like this:

---

2.1. UEFI Installation

NixOS can also be installed on UEFI systems. The procedure is by and large the same as a BIOS installation, with the following changes:
- You will need your drive's partition table to be stored using the GPT, rather than MBR, format. (That is likely already the case if your current operating system boots in UEFI mode). Use gdisk rather than fdisk to partition your disk.
- If you don't have one already, you will need to create a separate partition (called the EFP) with partition code EF00 and the GPT boot flag. It should be formatted as a vfat filesystem and be about ~100-200MB. You set configurations to have it mounted in boot.loader.efi.efiSysMountPoint (/boot by default).
- If you want your device to be bootable in BIOS (legacy) mode as well, and if you don't have one already, you will need to create a separate "BIOS boot" partition with partition code EF02. This partition does not need to be formatted, or mounted, and can be as small as 1MB.
- During installation, after mounting your installation partition to /mnt, you must manually mount the EFP partition to /mnt/boot (or your selected mountpoint).
- You must set boot.loader.grub.efiSupport to true. nixos-generate-config should do this automatically for new configurations when the installation device is booted in UEFI mode.
- If you have not booted the installation device in UEFI mode, you'll probably need to set boot.loader.grub.efiInstallAsRemovable to true and boot.loader.efi.canTouchEfiVariables to false.
- You may want to look at the options starting with boot.loader.efi and boot.loader.grub as well.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18731
base-commit: 9f2f523a59125864da2644a6127567b4cb509be0
