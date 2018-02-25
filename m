From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installer: Makes iso image compatible with *wrong* UEFI.
Date: Sun, 25 Feb 2018 05:35:48 +0000
Message-ID: <35528.patch.290f0f0451d0@nixpkgs.nixlore.dev>
In-Reply-To: <35528@nixpkgs.nixlore.dev>
References: <35528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35528/commits/290f0f0451d0525a0b0da0811ceac8ae83c14889
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 811449e9fe7e..befe2f29031b 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -81,6 +81,10 @@ let
     cp -v ${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${targetArch}.efi $out/EFI/boot/boot${targetArch}.efi
     mkdir -p $out/loader/entries
 
+    # Compatibility with *bad UEFI*
+    mkdir -p $out/EFI/Microsoft/Boot
+    cp $out/EFI/boot/boot${targetArch}.efi $out/EFI/Microsoft/Boot/bootmgfw.efi
+
     cat << EOF > $out/loader/entries/nixos-iso.conf
     title NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel}
     linux /boot/${config.system.boot.loader.kernelFile}
