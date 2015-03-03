From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] add several darwin-specific deps
Date: Tue, 03 Mar 2015 22:09:03 +0000
Message-ID: <6653.patch.edbbce514ea5@nixpkgs.nixlore.dev>
In-Reply-To: <6653@nixpkgs.nixlore.dev>
References: <6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6653/commits/edbbce514ea50abe9169a225f08b017aeb5fefb4
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libusb/default.nix     | 3 ++-
 pkgs/development/libraries/libusb1/default.nix    | 5 +++--
 pkgs/development/libraries/libuv/default.nix      | 8 ++++++--
 pkgs/development/tools/misc/pkgconfig/default.nix | 4 +++-
 pkgs/tools/graphics/transfig/builder.sh           | 3 +++
 pkgs/tools/security/gnupg/20.nix                  | 3 ++-
 pkgs/tools/security/pinentry/default.nix          | 4 ++--
 pkgs/top-level/all-packages.nix                   | 4 +++-
 8 files changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libusb/default.nix b/pkgs/development/libraries/libusb/default.nix
index 7aec64d596fc..8e52c9637cc8 100644
--- a/pkgs/development/libraries/libusb/default.nix
+++ b/pkgs/development/libraries/libusb/default.nix
@@ -1,9 +1,10 @@
-{stdenv, fetchurl, pkgconfig, libusb1}:
+{stdenv, fetchurl, pkgconfig, libusb1, darwin}:
 
 stdenv.mkDerivation {
   name = "libusb-compat-0.1.5";
 
   nativeBuildInputs = [ pkgconfig ];
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.libobjc darwin.IOKit ];
   propagatedBuildInputs = [ libusb1 ];
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
index 884db2b3b25a..56ce9209965c 100644
--- a/pkgs/development/libraries/libusb1/default.nix
+++ b/pkgs/development/libraries/libusb1/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, udev ? null }:
+{ stdenv, fetchurl, pkgconfig, darwin, udev ? null }:
 
 stdenv.mkDerivation rec {
   name = "libusb-1.0.19";
@@ -8,7 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "0h38p9rxfpg9vkrbyb120i1diq57qcln82h5fr7hvy82c20jql3c";
   };
 
-  buildInputs = [ pkgconfig ];
+  buildInputs = [ pkgconfig ] ++
+    stdenv.lib.optionals stdenv.isDarwin [ darwin.libobjc darwin.IOKit ];
   propagatedBuildInputs = stdenv.lib.optional stdenv.isLinux udev;
 
   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 3ce377dfb08a..b35cf1f7d8d7 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, autoconf, automake, libtool, pkgconfig }:
+{ stdenv, lib, fetchFromGitHub, autoconf, automake, libtool, pkgconfig, darwin }:
 
 let
   stable = "stable";
@@ -59,7 +59,11 @@ let
   mkWithAutotools = stability: version: sha256: stdenv.mkDerivation {
     name = mkName stability version;
     src = mkSrc version sha256;
-    buildInputs = [ automake autoconf libtool pkgconfig ];
+    buildInputs = [ automake autoconf libtool pkgconfig ] ++
+      stdenv.lib.optionals stdenv.isDarwin [
+        darwin.apple_sdk.frameworks.CoreServices
+        darwin.apple_sdk.frameworks.ApplicationServices
+      ];
     preConfigure = ''
       LIBTOOLIZE=libtoolize ./autogen.sh
     '';
diff --git a/pkgs/development/tools/misc/pkgconfig/default.nix b/pkgs/development/tools/misc/pkgconfig/default.nix
index 2ce1fd7b6e4d..2bbaa581802c 100644
--- a/pkgs/development/tools/misc/pkgconfig/default.nix
+++ b/pkgs/development/tools/misc/pkgconfig/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, automake, vanilla ? false}:
+{stdenv, fetchurl, automake, libiconv, vanilla ? false}:
 
 stdenv.mkDerivation (rec {
   name = "pkg-config-0.28";
@@ -10,6 +10,8 @@ stdenv.mkDerivation (rec {
     sha256 = "0igqq5m204w71m11y0nipbdf5apx87hwfll6axs12hn4dqfb6vkb";
   };
 
+  buildInputs = [ libiconv ];
+
   configureFlags = [ "--with-internal-glib" ];
 
   patches = if vanilla then [] else [
diff --git a/pkgs/tools/graphics/transfig/builder.sh b/pkgs/tools/graphics/transfig/builder.sh
index c466f759446c..a7aad1ee8c2e 100644
--- a/pkgs/tools/graphics/transfig/builder.sh
+++ b/pkgs/tools/graphics/transfig/builder.sh
@@ -27,6 +27,9 @@ configureImakefiles() {
 buildPhase() {
     xmkmf
     make Makefiles
+    for file in $(find . -name Makefile); do
+      substituteInPlace $file --replace /usr/bin/cc cc
+    done
     make
 }
 
diff --git a/pkgs/tools/security/gnupg/20.nix b/pkgs/tools/security/gnupg/20.nix
index 0fcf334bee0b..0e28253a73c5 100644
--- a/pkgs/tools/security/gnupg/20.nix
+++ b/pkgs/tools/security/gnupg/20.nix
@@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
 
   checkPhase="GNUPGHOME=`pwd` ./agent/gpg-agent --daemon make check";
 
-  doCheck = true;
+  # on darwin, sandbox prevents unix socket binding
+  doCheck = !stdenv.isDarwin;
 
   meta = {
     homepage = "http://gnupg.org/";
diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index bd81b61e12ad..a867601d2c28 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, pkgconfig, glib
+{ fetchurl, stdenv, pkgconfig, glib, libiconv
 , useGtk ? !stdenv.isDarwin, gtk
 , useNcurses ? true, ncurses
 , useQt4 ? false, qt4 }:
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "1awhajq21hcjgqfxg9czaxg555gij4bba6axrwg8w6lfmc3ml14h";
   };
 
-  buildInputs = let opt = stdenv.lib.optional; in []
+  buildInputs = let opt = stdenv.lib.optional; in [libiconv]
     ++ opt useGtk glib
     ++ opt useGtk gtk
     ++ opt useNcurses ncurses
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c67e6af1eba..739fa9548ca8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6632,7 +6632,9 @@ let
     then darwin.libunwind
     else callPackage ../development/libraries/libunwind { };
 
-  libuvVersions = recurseIntoAttrs (callPackage ../development/libraries/libuv { });
+  libuvVersions = recurseIntoAttrs (callPackage ../development/libraries/libuv {
+    libtool = if stdenv.isDarwin then libtool_2 else libtool;
+  });
 
   libv4l = lowPrio (v4l_utils.override {
     withQt4 = false;
