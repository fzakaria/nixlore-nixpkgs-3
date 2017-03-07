From: "Michael Raitza" <spacefrogg-github@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Tue, 07 Mar 2017 21:54:18 +0000
Message-ID: <23620.patch.7cba82003bff@nixpkgs.nixlore.dev>
In-Reply-To: <23620@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620/commits/7cba82003bff534e3c60769e904d9736700f0110
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.7/default.nix            |  1 +
 .../libraries/qt-5/5.7/qtinstaller.nix        | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/5.7/qtinstaller.nix

diff --git a/pkgs/development/libraries/qt-5/5.7/default.nix b/pkgs/development/libraries/qt-5/5.7/default.nix
index d62bd3d1b51d..a2c85256f5a2 100644
--- a/pkgs/development/libraries/qt-5/5.7/default.nix
+++ b/pkgs/development/libraries/qt-5/5.7/default.nix
@@ -77,6 +77,7 @@ let
       qtdoc = callPackage ./qtdoc.nix {};
       qtgraphicaleffects = callPackage ./qtgraphicaleffects.nix {};
       qtimageformats = callPackage ./qtimageformats.nix {};
+      qtinstaller = callPackage ./qtinstaller.nix { inherit mirror; };
       qtlocation = callPackage ./qtlocation.nix {};
       qtmultimedia = callPackage ./qtmultimedia.nix {
         inherit (pkgs.gst_all_1) gstreamer gst-plugins-base;
diff --git a/pkgs/development/libraries/qt-5/5.7/qtinstaller.nix b/pkgs/development/libraries/qt-5/5.7/qtinstaller.nix
new file mode 100644
index 000000000000..f7caf28b022f
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.7/qtinstaller.nix
@@ -0,0 +1,34 @@
+{ qtSubmodule, fetchurl, qtdeclarative , qttools, mirror }:
+
+qtSubmodule {
+  name = "qtinstaller";
+  qtInputs = [ qtdeclarative qttools ];
+  version = "2.0.3";
+  src = fetchurl {
+      url = "${mirror}/official_releases/qt-installer-framework/2.0.3/qt-installer-framework-opensource-2.0.3-src.tar.gz";
+      sha256 = "003gwjg02isw8qjyka377g1ahlisfyi44l6xfa4hvvdgqqq0hy2f";
+      name = "qt-installer-framework-opensource-src-2.0.3.tar.gz";
+  };
+
+  outputs = [ "out" "dev" "doc" ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib,share/qt-installer-framework}
+    cp -a bin/{archivegen,binarycreator,devtool,installerbase,repogen} $out/bin
+    cp -a lib/{libinstaller.so*,lib7z.a} $out/lib
+    cp -a examples $out/share/qt-installer-framework/
+  '';
+
+  postFixup = ''
+    moveToOutput "bin/archivegen" "$out"
+    moveToOutput "bin/binarycreator" "$out"
+    moveToOutput "bin/devtool" "$out"
+    moveToOutput "bin/installerbase" "$out"
+    moveToOutput "bin/repogen" "$out"
+    moveToOutput "share" "$doc"
+    moveToOutput "lib/libinstaller.so" "$out"
+    moveToOutput "lib/libinstaller.so.1" "$out"
+    moveToOutput "lib/libinstaller.so.1.0" "$out"
+    moveToOutput "lib/libinstaller.so.1.0.0" "$out"
+  '';
+}
