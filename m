From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sun, 01 Sep 2019 20:17:27 +0000
Message-ID: <67902.patch.7d52b30e750d@nixpkgs.nixlore.dev>
In-Reply-To: <67902@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902/commits/7d52b30e750dd8c8a5bd418c150e3161f9af0773
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../generic-extlinux-compatible/default.nix   |  4 +-
 .../extlinux-conf-builder.nix                 |  8 +-
 .../extlinux-conf-builder.sh                  |  5 +-
 .../loader/raspberrypi/firmware-builder.nix   | 27 +++++++
 .../loader/raspberrypi/firmware-builder.sh    | 58 +++++++++++++
 .../raspberrypi/raspberrypi-builder.nix       |  9 +--
 .../loader/raspberrypi/raspberrypi-builder.sh | 30 +------
 .../boot/loader/raspberrypi/raspberrypi.nix   | 81 ++++++++++---------
 .../boot/loader/raspberrypi/uboot-builder.nix | 37 ---------
 .../boot/loader/raspberrypi/uboot-builder.sh  | 38 ---------
 10 files changed, 141 insertions(+), 156 deletions(-)
 create mode 100644 nixos/modules/system/boot/loader/raspberrypi/firmware-builder.nix
 create mode 100644 nixos/modules/system/boot/loader/raspberrypi/firmware-builder.sh
 delete mode 100644 nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
 delete mode 100644 nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 5ef3c5cd52a8..766e263cb36f 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -10,9 +10,9 @@ let
   timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
 
   # The builder used to write during system activation
-  builder = import ./extlinux-conf-builder.nix { inherit pkgs; };
+  builder = pkgs.callPackage ./extlinux-conf-builder.nix { };
   # The builder exposed in populateCmd, which runs on the build architecture
-  populateBuilder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };
+  populateBuilder = pkgs.buildPackages.callPackage ./extlinux-conf-builder.nix { };
 in
 {
   options = {
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
index 576a07c1d272..35a6948d3f95 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
@@ -1,8 +1,8 @@
-{ pkgs }:
+{ lib, substituteAll, coreutils, gnused, bash }:
 
-pkgs.substituteAll {
+substituteAll {
   src = ./extlinux-conf-builder.sh;
   isExecutable = true;
-  path = [pkgs.coreutils pkgs.gnused pkgs.gnugrep];
-  inherit (pkgs) bash;
+  path = lib.makeBinPath [ coreutils gnused ];
+  inherit bash;
 }
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 1a0da0050291..3a42c51a4ecf 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -2,8 +2,7 @@
 
 shopt -s nullglob
 
-export PATH=/empty
-for i in @path@; do PATH=$PATH:$i/bin; done
+export PATH='@path@'
 
 usage() {
     echo "usage: $0 -t <timeout> -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>] [-n <dtbName>] [-r]" >&2
@@ -35,7 +34,7 @@ while getopts "t:c:d:g:n:r" opt; do
     esac
 done
 
-[ "$timeout" = "" -o "$default" = "" ] && usage
+[ -z "$timeout" -o -z "$default" ] && usage
 
 mkdir -p $target/nixos
 mkdir -p $target/extlinux
diff --git a/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.nix
new file mode 100644
index 000000000000..f7b7741f3bc8
--- /dev/null
+++ b/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.nix
@@ -0,0 +1,27 @@
+{ pkgs, lib, stdenv, substituteAll, coreutils, bash, raspberrypifw, version
+, ubootEnabled ? false }:
+
+let
+  uboot =
+    if version == 0 then
+      pkgs.ubootRaspberryPiZero
+    else if version == 1 then
+      pkgs.ubootRaspberryPi
+    else if version == 2 then
+      pkgs.ubootRaspberryPi2
+    else if version == 3 then
+      if stdenv.hostPlatform.isAarch64 then
+        pkgs.ubootRaspberryPi3_64bit
+      else
+        pkgs.ubootRaspberryPi3_32bit
+    else
+      throw "U-Boot is not yet supported on the Raspberry Pi 4.";
+in
+substituteAll {
+  src = ./firmware-builder.sh;
+  isExecutable = true;
+  path = lib.makeBinPath [ coreutils ];
+  inherit bash raspberrypifw;
+  uboot = lib.optionalString ubootEnabled uboot;
+}
+
diff --git a/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.sh
new file mode 100644
index 000000000000..206171fefa42
--- /dev/null
+++ b/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.sh
@@ -0,0 +1,58 @@
+#! @bash@/bin/sh -e
+
+shopt -s nullglob
+
+export PATH='@path@'
+
+usage() {
+    echo "usage: $0 -c <path-to-default-configuration> [-d <boot-dir>]" >&2
+    exit 1
+}
+
+configTxt=
+target=/boot # Target directory
+
+while getopts "c:d:" opt; do
+    case "$opt" in
+        c) configTxt="$OPTARG" ;;
+        d) target="$OPTARG" ;;
+        \?) usage ;;
+    esac
+done
+
+[ -z "$configTxt" ] && usage
+
+copyForced() {
+    local src="$1"
+    local dst="$2"
+    cp "$src" "$dst.tmp"
+    mv "$dst.tmp" "$dst"
+}
+
+# Add the firmware files
+fwdir='@raspberrypifw@/share/raspberrypi/boot/'
+copyForced "$fwdir/bootcode.bin" "$target/bootcode.bin"
+copyForced "$fwdir/fixup.dat"    "$target/fixup.dat"
+copyForced "$fwdir/fixup4.dat"   "$target/fixup4.dat"
+copyForced "$fwdir/fixup4cd.dat" "$target/fixup4cd.dat"
+copyForced "$fwdir/fixup4db.dat" "$target/fixup4db.dat"
+copyForced "$fwdir/fixup4x.dat"  "$target/fixup4x.dat"
+copyForced "$fwdir/fixup_cd.dat" "$target/fixup_cd.dat"
+copyForced "$fwdir/fixup_db.dat" "$target/fixup_db.dat"
+copyForced "$fwdir/fixup_x.dat"  "$target/fixup_x.dat"
+copyForced "$fwdir/start.elf"    "$target/start.elf"
+copyForced "$fwdir/start4.elf"   "$target/start4.elf"
+copyForced "$fwdir/start4cd.elf" "$target/start4cd.elf"
+copyForced "$fwdir/start4db.elf" "$target/start4db.elf"
+copyForced "$fwdir/start4x.elf"  "$target/start4x.elf"
+copyForced "$fwdir/start_cd.elf" "$target/start_cd.elf"
+copyForced "$fwdir/start_db.elf" "$target/start_db.elf"
+copyForced "$fwdir/start_x.elf"  "$target/start_x.elf"
+
+if [ -n '@uboot@' ]; then
+    # Add the uboot file
+    copyForced '@uboot@/u-boot.bin' "$target/u-boot-rpi.bin"
+fi
+
+# Add the config.txt
+copyForced "$configTxt" "$target/config.txt"
diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
index 64e106036abd..8690b39f13c5 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
@@ -1,9 +1,8 @@
-{ pkgs, configTxt, firmware ? pkgs.raspberrypifw }:
+{ lib, substituteAll, bash, coreutils, gnused }:
 
-pkgs.substituteAll {
+substituteAll {
   src = ./raspberrypi-builder.sh;
   isExecutable = true;
-  inherit (pkgs) bash;
-  path = [pkgs.coreutils pkgs.gnused pkgs.gnugrep];
-  inherit firmware configTxt;
+  inherit bash;
+  path = lib.makeBinPath [ coreutils gnused ];
 }
diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
index 0541ca1ba622..ad03428c0588 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
@@ -5,8 +5,7 @@ set -e
 
 shopt -s nullglob
 
-export PATH=/empty
-for i in @path@; do PATH=$PATH:$i/bin; done
+export PATH='@path@'
 
 usage() {
     echo "usage: $0 -c <path-to-default-configuration> [-d <boot-dir>]" >&2
@@ -24,6 +23,8 @@ while getopts "c:d:" opt; do
     esac
 done
 
+[ -z "$default" ] && usage
+
 echo "updating the boot generations directory..."
 
 mkdir -p $target/old
@@ -82,7 +83,6 @@ addEntry() {
     fi
 
     echo $(readlink -f $path) > $outdir/$generation-system
-    echo $(readlink -f $path/init) > $outdir/$generation-init
     cp $path/kernel-params $outdir/$generation-cmdline.txt
     echo $initrd > $outdir/$generation-initrd
     echo $kernel > $outdir/$generation-kernel
@@ -95,7 +95,6 @@ addEntry() {
         copyForced $dtb "$dst"
         filesCopied[$dst]=1
       done
-      cp "$(readlink -f "$path/init")" $target/nixos-init
       echo "`cat $path/kernel-params` init=$path/init" >$target/cmdline.txt
     fi
 }
@@ -112,29 +111,6 @@ for generation in $(
     addEntry $link $generation
 done
 
-# Add the firmware files
-fwdir=@firmware@/share/raspberrypi/boot/
-copyForced $fwdir/bootcode.bin  $target/bootcode.bin
-copyForced $fwdir/fixup.dat     $target/fixup.dat
-copyForced $fwdir/fixup4.dat    $target/fixup4.dat
-copyForced $fwdir/fixup4cd.dat  $target/fixup4cd.dat
-copyForced $fwdir/fixup4db.dat  $target/fixup4db.dat
-copyForced $fwdir/fixup4x.dat   $target/fixup4x.dat
-copyForced $fwdir/fixup_cd.dat  $target/fixup_cd.dat
-copyForced $fwdir/fixup_db.dat  $target/fixup_db.dat
-copyForced $fwdir/fixup_x.dat   $target/fixup_x.dat
-copyForced $fwdir/start.elf     $target/start.elf
-copyForced $fwdir/start4.elf    $target/start4.elf
-copyForced $fwdir/start4cd.elf  $target/start4cd.elf
-copyForced $fwdir/start4db.elf  $target/start4db.elf
-copyForced $fwdir/start4x.elf   $target/start4x.elf
-copyForced $fwdir/start_cd.elf  $target/start_cd.elf
-copyForced $fwdir/start_db.elf  $target/start_db.elf
-copyForced $fwdir/start_x.elf   $target/start_x.elf
-
-# Add the config.txt
-copyForced @configTxt@ $target/config.txt
-
 # Remove obsolete files from $target and $target/old.
 for fn in $target/old/*linux* $target/old/*initrd-initrd* $target/bcm*.dtb; do
     if ! test "${filesCopied[$fn]}" = 1; then
diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 1dde55074336..b89e389eb0e1 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -4,41 +4,28 @@ with lib;
 
 let
   cfg = config.boot.loader.raspberryPi;
-
-  builderUboot = import ./uboot-builder.nix { inherit pkgs configTxt; inherit (cfg) version; };
-  builderGeneric = import ./raspberrypi-builder.nix { inherit pkgs configTxt; };
-
-  builder =
-    if cfg.uboot.enable then
-      "${builderUboot} -g ${toString cfg.uboot.configurationLimit} -t ${timeoutStr} -c"
-    else
-      "${builderGeneric} -c";
-
   blCfg = config.boot.loader;
-  timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
 
-  isAarch64 = pkgs.stdenv.hostPlatform.isAarch64;
-  optional = pkgs.lib.optionalString;
 
-  configTxt =
-    pkgs.writeText "config.txt" (''
-      # U-Boot used to need this to work, regardless of whether UART is actually used or not.
-      # TODO: check when/if this can be removed.
-      enable_uart=1
+  firmwareBuilder = pkgs.callPackage ./firmware-builder.nix {
+    inherit (cfg) version;
+    ubootEnabled = cfg.uboot.enable;
+  };
+  extlinuxConfBuilder = pkgs.callPackage ../generic-extlinux-compatible/extlinux-conf-builder.nix { };
+  raspberryPiBuilder = pkgs.callPackage ./raspberrypi-builder.nix { };
+
+  builder = pkgs.writeScript "install-raspberrypi-bootloader.sh" (''
+    #!${pkgs.runtimeShell}
+    '${firmwareBuilder}' -d '${cfg.firmwareDir}' -c '${configTxt}'
+  '' + (if cfg.uboot.enable then ''
+    '${extlinuxConfBuilder}' -g '${toString cfg.uboot.configurationLimit}' -t '${timeoutStr}' -c "$@"
+  '' else ''
+    '${raspberryPiBuilder}' -d '${cfg.firmwareDir}' -c "$@"
+  ''));
 
-      # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
-      # when attempting to show low-voltage or overtemperature warnings.
-      avoid_warnings=1
-    '' + optional isAarch64 ''
-      # Boot in 64-bit mode.
-      arm_64bit=1
-    '' + (if cfg.uboot.enable then ''
-      kernel=u-boot-rpi.bin
-    '' else ''
-      kernel=kernel.img
-      initramfs initrd followkernel
-    '') + optional (cfg.firmwareConfig != null) cfg.firmwareConfig);
+  timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
 
+  configTxt = pkgs.writeText "config.txt" cfg.firmwareConfig;
 in
 
 {
@@ -62,13 +49,7 @@ in
       };
 
       uboot = {
-        enable = mkOption {
-          default = false;
-          type = types.bool;
-          description = lib.mdDoc ''
-            Enable using uboot as bootmanager for the raspberry pi.
-          '';
-        };
+        enable = mkEnableOption "U-Boot as the bootloader for the Raspberry Pi";
 
         configurationLimit = mkOption {
           default = 20;
@@ -78,17 +59,23 @@ in
             Maximum number of configurations in the boot menu.
           '';
         };
-
       };
 
       firmwareConfig = mkOption {
-        default = null;
-        type = types.nullOr types.lines;
+        type = types.lines;
         description = lib.mdDoc ''
           Extra options that will be appended to `/boot/config.txt` file.
           For possible values, see: https://www.raspberrypi.com/documentation/computers/config_txt.html
         '';
       };
+
+      firmwareDir = mkOption {
+        default = "/boot";
+        type = types.path;
+        description = lib.mdDoc ''
+          Mount point of the firmware partition.
+        '';
+      };
     };
   };
 
@@ -98,6 +85,20 @@ in
       message = "Only Raspberry Pi >= 3 supports aarch64.";
     };
 
+    boot.loader.raspberryPi.firmwareConfig = mkBefore (''
+      # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
+      # when attempting to show low-voltage or overtemperature warnings.
+      avoid_warnings=1
+    '' + optionalString pkgs.stdenv.hostPlatform.isAarch64 ''
+      # Boot in 64-bit mode.
+      arm_64bit=1
+    '' + (if cfg.uboot.enable then ''
+      kernel=u-boot-rpi.bin
+    '' else ''
+      kernel=kernel.img
+      initramfs initrd followkernel
+    ''));
+
     system.build.installBootLoader = builder;
     system.boot.loader.id = "raspberrypi";
     system.boot.loader.kernelFile = pkgs.stdenv.hostPlatform.linux-kernel.target;
diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
deleted file mode 100644
index a4352ab9a240..000000000000
--- a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ pkgs, version, configTxt }:
-
-let
-  isAarch64 = pkgs.stdenv.hostPlatform.isAarch64;
-
-  uboot =
-    if version == 0 then
-      pkgs.ubootRaspberryPiZero
-    else if version == 1 then
-      pkgs.ubootRaspberryPi
-    else if version == 2 then
-      pkgs.ubootRaspberryPi2
-    else if version == 3 then
-      if isAarch64 then
-        pkgs.ubootRaspberryPi3_64bit
-      else
-        pkgs.ubootRaspberryPi3_32bit
-    else
-      throw "U-Boot is not yet supported on the raspberry pi 4.";
-
-  extlinuxConfBuilder =
-    import ../generic-extlinux-compatible/extlinux-conf-builder.nix {
-      pkgs = pkgs.buildPackages;
-    };
-in
-pkgs.substituteAll {
-  src = ./uboot-builder.sh;
-  isExecutable = true;
-  inherit (pkgs) bash;
-  path = [pkgs.coreutils pkgs.gnused pkgs.gnugrep];
-  firmware = pkgs.raspberrypifw;
-  inherit uboot;
-  inherit configTxt;
-  inherit extlinuxConfBuilder;
-  inherit version;
-}
-
diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
deleted file mode 100644
index ea591427179f..000000000000
--- a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-#! @bash@/bin/sh -e
-
-target=/boot # Target directory
-
-while getopts "t:c:d:g:" opt; do
-    case "$opt" in
-        d) target="$OPTARG" ;;
-        *) ;;
-    esac
-done
-
-copyForced() {
-    local src="$1"
-    local dst="$2"
-    cp $src $dst.tmp
-    mv $dst.tmp $dst
-}
-
-# Call the extlinux builder
-"@extlinuxConfBuilder@" "$@"
-
-# Add the firmware files
-fwdir=@firmware@/share/raspberrypi/boot/
-copyForced $fwdir/bootcode.bin  $target/bootcode.bin
-copyForced $fwdir/fixup.dat     $target/fixup.dat
-copyForced $fwdir/fixup_cd.dat  $target/fixup_cd.dat
-copyForced $fwdir/fixup_db.dat  $target/fixup_db.dat
-copyForced $fwdir/fixup_x.dat   $target/fixup_x.dat
-copyForced $fwdir/start.elf     $target/start.elf
-copyForced $fwdir/start_cd.elf  $target/start_cd.elf
-copyForced $fwdir/start_db.elf  $target/start_db.elf
-copyForced $fwdir/start_x.elf   $target/start_x.elf
-
-# Add the uboot file
-copyForced @uboot@/u-boot.bin $target/u-boot-rpi.bin
-
-# Add the config.txt
-copyForced @configTxt@ $target/config.txt
