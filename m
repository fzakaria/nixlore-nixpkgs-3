From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/hardware.deviceTree: Move things around
Date: Mon, 29 Apr 2019 13:37:01 +0000
Message-ID: <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
In-Reply-To: <60422@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422/commits/28cf80acf8ef2d1d3f1a3f12bd7a959450b8ec58
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In response to comments, create a sub-folder for deviceTree packages
(starting with rpi), and a top-level package for helpers.
---
 nixos/modules/hardware/device-tree.nix        | 10 +++----
 pkgs/os-specific/linux/device-tree.nix        | 28 -------------------
 .../os-specific/linux/device-tree/default.nix | 17 +++++++++++
 .../linux/device-tree/raspberrypi.nix         | 14 ++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 5 files changed, 39 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/device-tree.nix
 create mode 100644 pkgs/os-specific/linux/device-tree/default.nix
 create mode 100644 pkgs/os-specific/linux/device-tree/raspberrypi.nix

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 200669395728..f57502d4c83e 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -19,8 +19,8 @@ in {
         base = mkOption {
           default = "${config.boot.kernelPackages.kernel}/dtbs";
           defaultText = "\${config.boot.kernelPackages.kernel}/dtbs";
-          example = literalExample "pkgs.deviceTree.raspberryPiDtbs";
-          type = types.nullOr types.path;
+          example = literalExample "pkgs.deviceTree_rpi";
+          type = types.path;
           description = ''
             The package containing the base device-tree (.dtb) to boot. Contains
             device trees bundled with the Linux kernel by default.
@@ -30,7 +30,7 @@ in {
         overlays = mkOption {
           default = [];
           example = literalExample
-            "[\"\${pkgs.deviceTree.raspberryPiOverlays}/w1-gpio.dtbo\"]";
+            "[\"\${pkgs.deviceTree_rpi.overlays}/w1-gpio.dtbo\"]";
           type = types.listOf types.path;
           description = ''
             A path containing device tree overlays (.dtbo) to be applied to all
@@ -41,9 +41,9 @@ in {
         package = mkOption {
           default = null;
           type = types.nullOr types.path;
+          internal = true;
           description = ''
-            A path containing device tree overlays (.dtbo) to be applied to all
-            base device-trees. Overrides `base` and `overlays`.
+            A path containing the result of applying `overlays` to `base`.
           '';
         };
       };
diff --git a/pkgs/os-specific/linux/device-tree.nix b/pkgs/os-specific/linux/device-tree.nix
deleted file mode 100644
index 81dccac8b8c8..000000000000
--- a/pkgs/os-specific/linux/device-tree.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenvNoCC, dtc, findutils, raspberrypifw }:
-
-with stdenvNoCC.lib; {
-  applyOverlays = (base: overlays: stdenvNoCC.mkDerivation {
-    name = "device-tree-overlays";
-    nativeBuildInputs = [ dtc findutils ];
-    buildCommand = let
-      quotedDtbos = concatMapStringsSep " " (o: "\"${toString o}\"") (toList overlays);
-    in ''
-      for dtb in $(find ${base} -name "*.dtb" ); do
-        outDtb=$out/$(realpath --relative-to "${base}" "$dtb")
-        mkdir -p "$(dirname "$outDtb")"
-        fdtoverlay -o "$outDtb" -i "$dtb" ${quotedDtbos};
-      done
-    '';
-  });
-
-  raspberryPiDtbs = stdenvNoCC.mkDerivation {
-    name = "raspberrypi-dtbs-${raspberrypifw.version}";
-    nativeBuildInputs = [ raspberrypifw ];
-    buildCommand = ''
-      mkdir -p $out/broadcom/
-      cp ${raspberrypifw}/share/raspberrypi/boot/bcm*.dtb $out/broadcom
-    '';
-  };
-
-  raspberryPiOverlays = "${raspberrypifw}/share/raspberrypi/boot/overlays";
-}
diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
new file mode 100644
index 000000000000..13d819a08a5b
--- /dev/null
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -0,0 +1,17 @@
+{ stdenvNoCC, dtc, findutils }:
+
+with stdenvNoCC.lib; {
+  applyOverlays = (base: overlays: stdenvNoCC.mkDerivation {
+    name = "device-tree-overlays";
+    nativeBuildInputs = [ dtc findutils ];
+    buildCommand = let
+      quotedDtbos = concatMapStringsSep " " (o: "\"${toString o}\"") (toList overlays);
+    in ''
+      for dtb in $(find ${base} -name "*.dtb" ); do
+        outDtb=$out/$(realpath --relative-to "${base}" "$dtb")
+        mkdir -p "$(dirname "$outDtb")"
+        fdtoverlay -o "$outDtb" -i "$dtb" ${quotedDtbos};
+      done
+    '';
+  });
+}
diff --git a/pkgs/os-specific/linux/device-tree/raspberrypi.nix b/pkgs/os-specific/linux/device-tree/raspberrypi.nix
new file mode 100644
index 000000000000..aa6edefd74d9
--- /dev/null
+++ b/pkgs/os-specific/linux/device-tree/raspberrypi.nix
@@ -0,0 +1,14 @@
+{ stdenvNoCC, raspberrypifw }:
+
+stdenvNoCC.mkDerivation {
+  name = "raspberrypi-dtbs-${raspberrypifw.version}";
+  nativeBuildInputs = [ raspberrypifw ];
+  buildCommand = ''
+    mkdir -p $out/broadcom/
+    cp ${raspberrypifw}/share/raspberrypi/boot/bcm*.dtb $out/broadcom
+  '';
+  passthru = {
+    # Compatible overlays that may be used
+    overlays = "${raspberrypifw}/share/raspberrypi/boot/overlays";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44cd12b4db6c..d5698ee3914b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -169,7 +169,9 @@ in
 
   demoit = callPackage ../servers/demoit { };
 
-  deviceTree = callPackage ../os-specific/linux/device-tree.nix {};
+  deviceTree = callPackage ../os-specific/linux/device-tree {};
+
+  device-tree_rpi = callPackage ../os-specific/linux/device-tree/raspberrypi.nix {};
 
   diffPlugins = (callPackage ../build-support/plugins.nix {}).diffPlugins;
 
