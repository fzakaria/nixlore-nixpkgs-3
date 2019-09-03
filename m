From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/hardware.deviceTree: Allow use of dtmerge
Date: Tue, 03 Sep 2019 07:33:49 +0000
Message-ID: <67989.patch.1475e6f2583a@nixpkgs.nixlore.dev>
In-Reply-To: <67989@nixpkgs.nixlore.dev>
References: <67989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67989/commits/1475e6f2583a3b5f23d09a5a07c7fa6a748802f4
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some raspberry pi overlays don't build with fdtoverlay
(github.com/raspberrypi/linux/issues/3198). Also, dtmerge supports
setting overlay parameters.

However, dtmerge is only available on ARM, so we can't use it
everywhere.
---
 nixos/modules/hardware/device-tree.nix        | 44 ++++++++++++++++---
 .../os-specific/linux/device-tree/default.nix | 43 ++++++++++++++----
 2 files changed, 72 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index f57502d4c83e..5a6a68d4d449 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -4,6 +4,25 @@ with lib;
 
 let
   cfg = config.hardware.deviceTree;
+  overlayType = types.submodule {
+    options = {
+      overlay = mkOption {
+        type = types.either (types.enum [ "-" ]) types.path;
+        description = "The overlay file to apply";
+        example = literalExample "[\"\${pkgs.deviceTree_rpi.overlays}/w1-gpio.dtbo\"]";
+      };
+      params = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        example = [ "i2s=on" ];
+        description = "The parameters to the overlay file.";
+      };
+    };
+  };
+  builders = {
+    dtc = pkgs.deviceTree.applyOverlays;
+    dtmerge = pkgs.deviceTree.mergeOverlays;
+  };
 in {
   options = {
       hardware.deviceTree = {
@@ -29,12 +48,21 @@ in {
 
         overlays = mkOption {
           default = [];
-          example = literalExample
-            "[\"\${pkgs.deviceTree_rpi.overlays}/w1-gpio.dtbo\"]";
-          type = types.listOf types.path;
+          type = types.listOf overlayType;
+          description = ''
+            A path containing device tree overlays (.dtbo) and parameters to be
+            applied to all base device-trees.
+          '';
+        };
+
+        # see https://github.com/raspberrypi/linux/issues/3198
+        builder = mkOption {
+          default = "dtc";
+          type = types.enum [ "dtc" "dtmerge" ];
           description = ''
-            A path containing device tree overlays (.dtbo) to be applied to all
-            base device-trees.
+            Whether to use `dtc` or `dtmerge` to build the overlay. Use of
+            parameters and some Raspberry Pi overlays require `dtmerge`, but
+            this is only available for ARM.
           '';
         };
 
@@ -51,6 +79,10 @@ in {
 
   config = mkIf (cfg.enable) {
     hardware.deviceTree.package = if (cfg.overlays != [])
-      then pkgs.deviceTree.applyOverlays cfg.base cfg.overlays else cfg.base;
+      then (getAttr cfg.builder builders) cfg.base cfg.overlays else cfg.base;
+      assertions = [{
+        assertion = (cfg.builder == "dtc") -> (all (o: length o.params == 0) cfg.overlays);
+        message = "The `dtc` builder does not support overlay parameters";
+      }];
   };
 }
diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index 13d819a08a5b..3412cdd17623 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -1,17 +1,42 @@
-{ stdenvNoCC, dtc, findutils }:
+{ stdenvNoCC, dtc, raspberrypi-tools, findutils }:
 
 with stdenvNoCC.lib; {
-  applyOverlays = (base: overlays: stdenvNoCC.mkDerivation {
+  # Merge overlays with `fdtoverlay` from `dtc`
+  applyOverlays = (base: overlays': stdenvNoCC.mkDerivation (let
+    overlays = toList overlays';
+    overlayPaths = assert all (o: length o.params == 0) overlays;
+      map (o: o.overlay) overlays;
+  in {
     name = "device-tree-overlays";
     nativeBuildInputs = [ dtc findutils ];
-    buildCommand = let
-      quotedDtbos = concatMapStringsSep " " (o: "\"${toString o}\"") (toList overlays);
-    in ''
-      for dtb in $(find ${base} -name "*.dtb" ); do
-        outDtb=$out/$(realpath --relative-to "${base}" "$dtb")
+    buildCommand = ''
+      for dtb in $(find ${escapeShellArg base} -name "*.dtb" ); do
+        outDtb=$out/$(realpath --relative-to ${escapeShellArg base} "$dtb")
         mkdir -p "$(dirname "$outDtb")"
-        fdtoverlay -o "$outDtb" -i "$dtb" ${quotedDtbos};
+        fdtoverlay -o "$outDtb" -i "$dtb" ${escapeShellArgs overlayPaths};
       done
     '';
-  });
+  }));
+
+  # Merge overlays with `dtmerge` from `raspberrypi-tools`
+  mergeOverlays = (base: overlays': stdenvNoCC.mkDerivation (let
+    overlays = toList overlays';
+    dtmergeCommands = concatImapStringsSep "\n" (i: o: ''
+      dtmerge $TMPDIR/${toString (i - 1)}.dtb $TMPDIR/${toString i}.dtb \
+        ${escapeShellArg o.overlay} ${escapeShellArgs o.params}
+    '') overlays;
+  in {
+    name = "device-tree-overlays";
+    nativeBuildInputs = [ raspberrypi-tools findutils ];
+    buildCommand = ''
+      for dtb in $(find ${escapeShellArg base} -name "*.dtb" ); do
+        cp -f $dtb $TMPDIR/0.dtb
+        ${dtmergeCommands}
+
+        outDtb=$out/$(realpath --relative-to ${escapeShellArg base} "$dtb")
+        mkdir -p "$(dirname "$outDtb")"
+        cp $TMPDIR/${toString (length overlays)}.dtb $outDtb
+      done
+    '';
+  }));
 }
