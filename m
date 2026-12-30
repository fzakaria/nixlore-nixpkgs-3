From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.xpad-noone, nixos/xpad-noone: drop
Date: Wed, 30 Dec 2026 11:46:40 +0000
Message-ID: <609402.patch.53f4d8d62b63@nixpkgs.nixlore.dev>
In-Reply-To: <609402@nixpkgs.nixlore.dev>
References: <609402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609402/commits/53f4d8d62b6337ce01a2fb326e4a5215d40d1369
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream discontinued xpad-noone after xone stopped blacklisting the
in-tree xpad driver
(https://github.com/forkymcforkface/xpad-noone/commit/89e50526fa1f3e4350388bbf1aa3f3a8c26099b4),
and hardware.xone no longer depends on it.

Assisted-by: Antigravity 1.5.29 (Gemini 4 Neon)
---
 .../manual/release-notes/rl-2505.section.md   |  4 +-
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/hardware/xpad-noone.nix         | 25 ---------
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  3 +
 pkgs/os-specific/linux/xpad-noone/default.nix | 55 -------------------
 pkgs/top-level/linux-kernels.nix              |  3 +-
 7 files changed, 8 insertions(+), 85 deletions(-)
 delete mode 100644 nixos/modules/hardware/xpad-noone.nix
 delete mode 100644 pkgs/os-specific/linux/xpad-noone/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 2a063c5b4a9c..90a6ef3e09b1 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -64,7 +64,7 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 
 - [Yggdrasil-Jumper](https://github.com/one-d-wide/yggdrasil-jumper), an independent project that aims to transparently reduce latency of a connection over Yggdrasil network, utilizing NAT traversal to automatically bypass intermediary nodes. Available as [services.yggdrasil-jumper](#opt-services.yggdrasil-jumper.enable).
 
-- [xpad-noone](https://github.com/medusalix/xpad-noone) is the original upstream xpad driver from the Linux kernel with support for Xbox One controllers removed — especially useful for people who want to use an XBox One controller under the `xone` driver and an Xbox 360 controller under the `xpad` driver at the same time. Available as [hardware.xpad-noone](#opt-hardware.xpad-noone.enable).
+- [xpad-noone](https://github.com/medusalix/xpad-noone) is the original upstream xpad driver from the Linux kernel with support for Xbox One controllers removed — especially useful for people who want to use an XBox One controller under the `xone` driver and an Xbox 360 controller under the `xpad` driver at the same time. Available as `hardware.xpad-noone.enable`.
 
 - [uMurmur](https://umurmur.net), minimalistic Mumble server primarily targeted to run on embedded computers. Available as [services.umurmur](#opt-services.umurmur.enable).
 
@@ -459,7 +459,7 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 
 - [`system.stateVersion`](#opt-system.stateVersion) is now validated and must be in the `"YY.MM"` format, ideally corresponding to a prior NixOS release.
 
-- [`hardware.xone`](#opt-hardware.xone.enable) will also enable [`hardware.xpad-noone`](#opt-hardware.xpad-noone.enable) to provide Xbox 360 driver by default.
+- [`hardware.xone`](#opt-hardware.xone.enable) will also enable `hardware.xpad-noone.enable` to provide Xbox 360 driver by default.
 
 - `services.mysql` now supports easy cluster setup via [`services.mysql.galeraCluster`](#opt-services.mysql.galeraCluster.enable) option.
 
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 751c82e4f399..2e9df80a8153 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -36,6 +36,8 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- The `hardware.xpad-noone` module and `linuxPackages.xpad-noone` package have been removed because upstream discontinued `xpad-noone` after `xone` stopped blacklisting the in-tree `xpad` driver. [`hardware.xone`](#opt-hardware.xone.enable) now uses the in-tree `xpad` driver instead.
+
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
diff --git a/nixos/modules/hardware/xpad-noone.nix b/nixos/modules/hardware/xpad-noone.nix
deleted file mode 100644
index 7b33d7b1c8b0..000000000000
--- a/nixos/modules/hardware/xpad-noone.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  config,
-  lib,
-  ...
-}:
-
-let
-  cfg = config.hardware.xpad-noone;
-in
-{
-  options.hardware.xpad-noone = {
-    enable = lib.mkEnableOption "the Xpad driver from the Linux kernel with support for Xbox One controllers removed";
-  };
-
-  config = lib.mkIf cfg.enable {
-    boot = {
-      blacklistedKernelModules = [ "xpad" ];
-      extraModulePackages = with config.boot.kernelPackages; [ xpad-noone ];
-    };
-  };
-
-  meta = {
-    maintainers = with lib.maintainers; [ Cryolitia ];
-  };
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..c36cb3d74a38 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -134,7 +134,6 @@
   ./hardware/video/webcam/ipu7.nix
   ./hardware/wooting.nix
   ./hardware/xone.nix
-  ./hardware/xpad-noone.nix
   ./hardware/xpadneo.nix
   ./i18n/input-method/default.nix
   ./i18n/input-method/fcitx5.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index cb133632278f..9a485f3f6b9d 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -631,6 +631,9 @@ in
     (mkRemovedOptionModule [ "boot" "loader" "refind" ] ''
       boot.loader.refind has been removed together with pkgs.refind because rEFInd was unmaintained.
     '')
+    (mkRemovedOptionModule [ "hardware" "xpad-noone" ] ''
+      hardware.xpad-noone has been removed together with linuxPackages.xpad-noone because upstream discontinued xpad-noone after xone stopped blacklisting the in-tree xpad driver.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
deleted file mode 100644
index 1a41092343c9..000000000000
--- a/pkgs/os-specific/linux/xpad-noone/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  kernel,
-  kernelModuleMakeFlags,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xpad-noone";
-  version = "0-unstable-2026-12-18";
-
-  src = fetchFromGitHub {
-    owner = "forkymcforkface";
-    repo = finalAttrs.pname;
-    rev = "f5b82c75932dd99d5041e25b6de2a58d3cd2a076";
-    hash = "sha256-xhu6KleoYvkAMlK/6sn4zgZ1voAttAN+PXJ2CkVomfg=";
-  };
-
-  hardeningDisable = [ "pic" ];
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=kernel/drivers/xpad-noone"
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile --replace-fail "/lib/modules/\$(KVERSION)/build" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-  '';
-
-  installTargets = [ "modules_install" ];
-
-  installFlags = [
-    "-C"
-    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://github.com/forkymcforkface/xpad-noone";
-    description = "Xpad driver from the Linux kernel with support for Xbox One controllers removed";
-    license = with lib.licenses; [
-      gpl2Only
-    ];
-    maintainers = with lib.maintainers; [ Cryolitia ];
-    platforms = lib.platforms.linux;
-    broken = kernel.kernelOlder "5.15";
-  };
-})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3582561c40f5..676324225482 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -593,8 +593,6 @@ in
 
         tsme-test = callPackage ../os-specific/linux/tsme-test { };
 
-        xpad-noone = callPackage ../os-specific/linux/xpad-noone { };
-
       }
       // lib.optionalAttrs config.allowAliases {
         zfs = throw "linuxPackages.zfs has been removed, use zfs_* instead, or linuxPackages.\${pkgs.zfs.kernelModuleAttribute}"; # added 2025-01-23
@@ -622,6 +620,7 @@ in
         nvidia_dc_565 = throw "nvidiaPackages.dc_565 has reached end of life, see https://endoflife.date/nvidia"; # added 2026-02-10
         nvidia_dc_535 = throw "nvidiaPackages.dc_535 removed, soon reaches end of life, see https://endoflife.date/nvidia"; # added 2026-03-08
         fwts-efi-runtime = throw "fwts-efi-runtime has been replaced by efi_test starting with kernel version 4.8, see https://bugs.launchpad.net/fwts/+bug/2138473"; # added 2026-05-16
+        xpad-noone = throw "xpad-noone has been removed because upstream discontinued it after xone stopped blacklisting the in-tree xpad driver."; # added 2026-12-29
       }
     )).extend
       (lib.fixedPoints.composeManyExtensions kernelPackagesExtensions);
