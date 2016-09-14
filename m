From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix boot.loader.grub.mirroredBoots when UEFI booting
Date: Wed, 14 Sep 2016 15:15:08 +0000
Message-ID: <18584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18584
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello,

I have one machine with three HDDs on ZFS RAID-Z and UEFI booting. Could we please make it work with Grub?
### Steps to reproduce

I have three FAT-32 partitions, one in each HDD and mounted in /boot1, /boot2 and /boot3. If I use the following configuration:
```
  boot.loader.grub = {
    enable = true;
    version = 2;
    zfsSupport = true;
    efiSupport = true;
    mirroredBoots = [
      { devices = [ "nodev" ]; path = "/boot1"; efiSysMountPoint = "/boot1"; }
      { devices = [ "nodev" ]; path = "/boot2"; efiSysMountPoint = "/boot2"; }
      { devices = [ "nodev" ]; path = "/boot3"; efiSysMountPoint = "/boot3"; }
    ];
  };

  boot.loader.efi.canTouchEfiVariables = true;
```
then `nixos-rebuild switch` shoots this error:
```
building Nix...
building the system configuration...
error: 
Failed assertions:
- You cannot have duplicated devices in mirroredBoots
(use ‘--show-trace’ to show detailed location information)
```
Could anyone help me fix the assertion at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/grub.nix#L468, so that "nodev" can be used multiple times?

I tried writing it like that:
```
assertion = all (c: c < 2) (mapAttrsToList (_: c: c) bootDeviceCounters) || !cfg.efiSupport;
```
but it didn't work. Currently, my setup is working properly with this assertion removed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18584
