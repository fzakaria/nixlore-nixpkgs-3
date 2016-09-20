From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lxappearance: move from pkgs/applications/misc/ to pkgs/desktops/lxde/core/
Date: Tue, 20 Sep 2016 01:31:14 +0000
Message-ID: <18773.patch.18e696e97b58@nixpkgs.nixlore.dev>
In-Reply-To: <18773@nixpkgs.nixlore.dev>
References: <18773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18773/commits/18e696e97b5815fb96ffe18a9ea03a924685a3b1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lxappearance/default.nix | 17 -----------------
 .../desktops/lxde/core/lxappearance/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix                 |  2 +-
 3 files changed, 18 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/applications/misc/lxappearance/default.nix
 create mode 100644 pkgs/desktops/lxde/core/lxappearance/default.nix

diff --git a/pkgs/applications/misc/lxappearance/default.nix b/pkgs/applications/misc/lxappearance/default.nix
deleted file mode 100644
index 8683d5b3cea5..000000000000
--- a/pkgs/applications/misc/lxappearance/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ stdenv, fetchurl, intltool, pkgconfig, libX11, gtk2 }:
-
-stdenv.mkDerivation rec {
-  name = "lxappearance-0.6.1";
-  src = fetchurl{
-    url = "mirror://sourceforge/project/lxde/LXAppearance/${name}.tar.xz";
-    sha256 = "1phnv1b2jdj2vlibjyc9z01izcf3k5zxj8glsaf0i3vh77zqmqq9";
-  };
-  buildInputs = [ intltool libX11 pkgconfig gtk2 ];
-  meta = {
-    description = "A lightweight program for configuring the theme and fonts of gtk applications";
-    maintainers = [ stdenv.lib.maintainers.hinton ];
-    platforms = stdenv.lib.platforms.all;
-    license = stdenv.lib.licenses.gpl2;
-    homepage = "http://lxappearance.sourceforce.net/";
-  };
-}
diff --git a/pkgs/desktops/lxde/core/lxappearance/default.nix b/pkgs/desktops/lxde/core/lxappearance/default.nix
new file mode 100644
index 000000000000..8683d5b3cea5
--- /dev/null
+++ b/pkgs/desktops/lxde/core/lxappearance/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchurl, intltool, pkgconfig, libX11, gtk2 }:
+
+stdenv.mkDerivation rec {
+  name = "lxappearance-0.6.1";
+  src = fetchurl{
+    url = "mirror://sourceforge/project/lxde/LXAppearance/${name}.tar.xz";
+    sha256 = "1phnv1b2jdj2vlibjyc9z01izcf3k5zxj8glsaf0i3vh77zqmqq9";
+  };
+  buildInputs = [ intltool libX11 pkgconfig gtk2 ];
+  meta = {
+    description = "A lightweight program for configuring the theme and fonts of gtk applications";
+    maintainers = [ stdenv.lib.maintainers.hinton ];
+    platforms = stdenv.lib.platforms.all;
+    license = stdenv.lib.licenses.gpl2;
+    homepage = "http://lxappearance.sourceforce.net/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 693f00405155..f4e60f9aa158 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5814,7 +5814,7 @@ in
 
   kanif = callPackage ../applications/networking/cluster/kanif { };
 
-  lxappearance = callPackage ../applications/misc/lxappearance {};
+  lxappearance = callPackage ../desktops/lxde/core/lxappearance {};
 
   lxmenu-data = callPackage ../desktops/lxde/core/lxmenu-data.nix { };
 
