From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refine
Date: Sun, 27 Dec 2015 20:40:35 +0000
Message-ID: <11982.patch.7b03c781ac81@nixpkgs.nixlore.dev>
In-Reply-To: <11982@nixpkgs.nixlore.dev>
References: <11982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11982/commits/7b03c781ac81bb631ee55391aac51d66b88ed3c9
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/darktable/default.nix            | 32 +++++++++++++------
 .../applications/misc/osm-gps-map/default.nix | 23 +++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++
 3 files changed, 51 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/misc/osm-gps-map/default.nix

diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
index 38d1b84b7d25..4e5b98c6cb64 100644
--- a/pkgs/applications/graphics/darktable/default.nix
+++ b/pkgs/applications/graphics/darktable/default.nix
@@ -8,33 +8,47 @@
 
 assert stdenv ? glibc;
 
-stdenv.mkDerivation rec {
+with stdenv.lib;
+
+let
   version = if majorVersion == 1 then "1.6.9" else "2.0.0";
+  sha256 = if majorVersion == 1 then "0wri89ygjpv7npiz58mnydhgldywp6arqp9jq3v0g54a56fiwwhg" else "1cbwvzqn3158cy7r499rdwipx7fpb30lrrvh6jy5a4xvpcjzbwnl";
+
+  optionalPreConfigure = if majorVersion == 1 then ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gtk}/include/gtk-2.0"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gtk}/lib/gtk-2.0/include"
+  '' else ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gtk3}/include/gtk-3.0"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gtk3}/lib/gtk-3.0/include"
+  '';
+
+  optionalBuildInputs = if majorVersion == 1 then [gtk libraw1394] else [gtk3 lua5_2 (pugixml.override {pic = true;})];
+
+in
+
+stdenv.mkDerivation rec {
+inherit version;
   name = "darktable-${version}";
 
   src = fetchurl {
     url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    sha256 = if majorVersion == 1 then "0wri89ygjpv7npiz58mnydhgldywp6arqp9jq3v0g54a56fiwwhg" else "1cbwvzqn3158cy7r499rdwipx7fpb30lrrvh6jy5a4xvpcjzbwnl";
+    sha256 = sha256;
   };
 
   buildInputs =
-    [ GConf atk cairo cmake curl dbus_glib exiv2 glib libgnome_keyring (if  majorVersion == 1 then gtk else gtk3)
+    [ GConf atk cairo cmake curl dbus_glib exiv2 glib libgnome_keyring
       ilmbase intltool lcms lcms2 lensfun libXau libXdmcp libexif
       libglade libgphoto2 libjpeg libpng libpthreadstubs
       librsvg libtiff libxcb openexr pixman pkgconfig sqlite libxslt
       libsoup graphicsmagick SDL json_glib openjpeg mesa
-    ]
-++ stdenv.lib.optional (majorVersion == 1) libraw1394
-++ stdenv.lib.optional (majorVersion == 2) [ lua5_2 (pugixml.override {pic = true;}) ];
+    ] ++ optionalBuildInputs;
 
   preConfigure = ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gtk}/include/gtk-2.0"
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gtk}/lib/gtk-2.0/include"
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${cairo}/include/cairo"
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${atk}/include/atk-1.0"
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${ilmbase}/include/OpenEXR"
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${openexr}/include/OpenEXR"
-  '';
+  '' + optionalPreConfigure;
 
   cmakeFlags = [
     "-DPTHREAD_INCLUDE_DIR=${stdenv.glibc}/include"
diff --git a/pkgs/applications/misc/osm-gps-map/default.nix b/pkgs/applications/misc/osm-gps-map/default.nix
new file mode 100644
index 000000000000..4870b499bcac
--- /dev/null
+++ b/pkgs/applications/misc/osm-gps-map/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, autoconf, automake, gtkdoc, libtool, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  version = "1.1.0";
+  name = "osm-gps-map-${version}";
+
+  src = fetchFromGitHub {
+    owner = "nzjrs";
+    repo = "osm-gps-map";
+    rev = "${version}";
+    sha256 = "0hx6s67cnf37b8z4kcm6dsmnyrp2qlhvr3zhk3g3lq8ra5wrmn1v";
+  };
+
+ nativeBuildInputs = [ autoreconfHook autoconf automake libtool gtkdoc];
+
+  buildInputs = [ ];
+
+  meta = with stdenv.lib; {
+    description = "Gtk+ Widget for Displaying OpenStreetMap tiles";
+    homepage = http://nzjrs.github.io/osm-gps-map;
+    maintainers = [ maintainers.ikervagyok ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5818cc602467..bba9fa61f3d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11365,6 +11365,11 @@ let
   };
   darktable2 = darktable.override {majorVersion = 2;};
 
+  osm-gps-map = callPackage ../applications/misc/osm-gps-map {
+    inherit (gnome) gtkdoc;
+  };
+
+
   das_watchdog = callPackage ../tools/system/das_watchdog { };
 
   dbvisualizer = callPackage ../applications/misc/dbvisualizer {};
