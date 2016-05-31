From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mate-themes: move to pkgs/desktops/mate/
Date: Tue, 31 May 2016 18:17:58 +0000
Message-ID: <15872.patch.e428c0346f33@nixpkgs.nixlore.dev>
In-Reply-To: <15872@nixpkgs.nixlore.dev>
References: <15872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15872/commits/e428c0346f334be1371436d67c9bd525c5d2fe50
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/default.nix             |  1 +
 pkgs/desktops/mate/mate-themes/default.nix | 26 ++++++++++++++++++++++
 pkgs/misc/themes/mate-themes/default.nix   | 26 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 4 files changed, 27 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/desktops/mate/mate-themes/default.nix
 delete mode 100644 pkgs/misc/themes/mate-themes/default.nix

diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 8758e5a286dd..e3095b5474d5 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -2,4 +2,5 @@
 rec {
   mate-common = callPackage ./mate-common { };
   mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
+  mate-themes = callPackage ./mate-themes { };
 }
diff --git a/pkgs/desktops/mate/mate-themes/default.nix b/pkgs/desktops/mate/mate-themes/default.nix
new file mode 100644
index 000000000000..bc622ef3729f
--- /dev/null
+++ b/pkgs/desktops/mate/mate-themes/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, pkgconfig, intltool, gtk2, gtk_engines,
+gtk-engine-murrine, gdk_pixbuf, librsvg }:
+
+stdenv.mkDerivation rec {
+  name = "mate-themes-${version}";
+  version = "${major-ver}.${minor-ver}";
+  major-ver = "3.18";
+  minor-ver = "1";
+
+  src = fetchurl {
+    url = "http://pub.mate-desktop.org/releases/themes/${major-ver}/${name}.tar.xz";
+    sha256 = "0lkp6jqvnxp6jly35iw89paqs279nvhqg01ig92n1xcfp8yrqq9c";
+  };
+
+  nativeBuildInputs = [ pkgconfig intltool ];
+
+  buildInputs = [ gtk2 gtk_engines gtk-engine-murrine gdk_pixbuf librsvg ];
+
+  meta = {
+    description = "A set of themes from MATE";
+    homepage = "http://mate-desktop.org";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.romildo ];
+  };
+}
diff --git a/pkgs/misc/themes/mate-themes/default.nix b/pkgs/misc/themes/mate-themes/default.nix
deleted file mode 100644
index bc622ef3729f..000000000000
--- a/pkgs/misc/themes/mate-themes/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, intltool, gtk2, gtk_engines,
-gtk-engine-murrine, gdk_pixbuf, librsvg }:
-
-stdenv.mkDerivation rec {
-  name = "mate-themes-${version}";
-  version = "${major-ver}.${minor-ver}";
-  major-ver = "3.18";
-  minor-ver = "1";
-
-  src = fetchurl {
-    url = "http://pub.mate-desktop.org/releases/themes/${major-ver}/${name}.tar.xz";
-    sha256 = "0lkp6jqvnxp6jly35iw89paqs279nvhqg01ig92n1xcfp8yrqq9c";
-  };
-
-  nativeBuildInputs = [ pkgconfig intltool ];
-
-  buildInputs = [ gtk2 gtk_engines gtk-engine-murrine gdk_pixbuf librsvg ];
-
-  meta = {
-    description = "A set of themes from MATE";
-    homepage = "http://mate-desktop.org";
-    license = stdenv.lib.licenses.lgpl21;
-    platforms = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfa5560a1850..1dceceaac33b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15770,8 +15770,6 @@ in
 
   mate-icon-theme = callPackage ../misc/themes/mate-icon-theme { };
 
-  mate-themes = callPackage ../misc/themes/mate-themes { };
-
   numix-gtk-theme = callPackage ../misc/themes/numix-gtk-theme { };
 
   kde5PackagesFun = self: with self; {
