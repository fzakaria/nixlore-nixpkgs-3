From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] installer: Makes iso image compatible with *wrong* UEFI.
Date: Sun, 25 Feb 2018 05:35:47 +0000
Message-ID: <35528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35528
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This change will help users with arguably broken UEFI implementations.
It has been reported that at least one specific motherboard has this
problem, and that other motherboards can exhibit the same behaviour.

Those UEFI implementations are not following the spec with regard to the
autodetection:

> The format of the file path is defined as `<EFI_SYSTEM_PARTITION>/EFI/BOOT/BOOT<MACHINE_TYPE_SHORT_NAME>.EFI`;

Those boards will, instead, try to boot the default location of windows'
UEFI bootloader

> `/EFI/Microsoft/Boot/bootmgfw.efi`

This change *only affects the installation media*. It may be necessary
to document the caveat that some (older?) motherboards exhibit such
behaviour, possibly on the users' wiki; users of such computers may want
to install a secondary bootloader like rEFInd, or copy the bootloader
installed by NixOS to that location after their successful installation.

See:

  * https://wiki.archlinux.org/index.php/Unified_Extensible_Firmware_Interface#UEFI_boot_loader_does_not_show_up_in_firmware_menu
  * https://logs.nix.samueldr.com/nixos/2018-02-25#1519530841-1519530628;

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I couldn't verify whether the installer would boot on such hardware, but the file is at the expected location.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35528
base-commit: 3c57e770cf7756804ca51ce75ea235705c170c71
