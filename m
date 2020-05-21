From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "virtualisation: add vmware-image (#88474)"
Date: Thu, 21 May 2020 15:48:12 +0000
Message-ID: <88522.patch.a5ac49270b62@nixpkgs.nixlore.dev>
In-Reply-To: <88522@nixpkgs.nixlore.dev>
References: <88522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88522/commits/a5ac49270b6289b305cf80be8e05635e69cc7775
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3f18ba78e406c2643e49b9c9e9212d4fee98cd39.
---
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/virtualisation/vmware-image.nix | 90 -------------------
 2 files changed, 91 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/vmware-image.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 771009221fa3..89677970dd9a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1005,7 +1005,6 @@
   ./virtualisation/virtualbox-guest.nix
   ./virtualisation/virtualbox-host.nix
   ./virtualisation/vmware-guest.nix
-  ./virtualisation/vmware-image.nix
   ./virtualisation/xen-dom0.nix
   ./virtualisation/xe-guest-utilities.nix
 ]
diff --git a/nixos/modules/virtualisation/vmware-image.nix b/nixos/modules/virtualisation/vmware-image.nix
deleted file mode 100644
index 9da9e145f7a9..000000000000
--- a/nixos/modules/virtualisation/vmware-image.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ config, pkgs, lib, ... }:
-
-with lib;
-
-let
-  boolToStr = value: if value then "on" else "off";
-  cfg = config.vmware;
-
-  subformats = [
-    "monolithicSparse"
-    "monolithicFlat"
-    "twoGbMaxExtentSparse"
-    "twoGbMaxExtentFlat"
-    "streamOptimized"
-  ];
-
-in {
-  options = {
-    vmware = {
-      baseImageSize = mkOption {
-        type = types.int;
-        default = 2048;
-        description = ''
-          The size of the VMWare base image in MiB.
-        '';
-      };
-      vmDerivationName = mkOption {
-        type = types.str;
-        default = "nixos-vmware-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";
-        description = ''
-          The name of the derivation for the VMWare appliance.
-        '';
-      };
-      vmFileName = mkOption {
-        type = types.str;
-        default = "nixos-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.vmdk";
-        description = ''
-          The file name of the VMWare appliance.
-        '';
-      };
-      vmSubformat = mkOption {
-        type = types.enum subformats;
-        default = "monolithicSparse";
-        description = "Specifies which VMDK subformat to use.";
-      };
-      vmCompat6 = mkOption {
-        type = types.bool;
-        default = false;
-        example = true;
-        description = "Create a VMDK version 6 image (instead of version 4).";
-      };
-    };
-  };
-
-  config = {
-    system.build.vmwareImage = import ../../lib/make-disk-image.nix {
-      name = cfg.vmDerivationName;
-      postVM = ''
-        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o compat6=${boolToStr cfg.vmCompat6},subformat=${cfg.vmSubformat} -O vmdk $diskImage $out/${cfg.vmFileName}
-        rm $diskImage
-      '';
-      format = "raw";
-      diskSize = cfg.baseImageSize;
-      partitionTableType = "efi";
-      inherit config lib pkgs;
-    };
-
-    fileSystems."/" = {
-      device = "/dev/disk/by-label/nixos";
-      autoResize = true;
-      fsType = "ext4";
-    };
-
-    fileSystems."/boot" = {
-      device = "/dev/disk/by-label/ESP";
-      fsType = "vfat";
-    };
-
-    boot.growPartition = true;
-
-    boot.loader.grub = {
-      version = 2;
-      device = "nodev";
-      efiSupport = true;
-      efiInstallAsRemovable = true;
-    };
-
-    virtualisation.vmware.guest.enable = true;
-  };
-}
