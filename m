From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/43] xaos: reimplement using mkDerivation
Date: Tue, 24 Nov 2015 14:07:11 +0000
Message-ID: <11248.patch.ddb9c3b7013d@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248/commits/ddb9c3b7013d25293c684e989422e6f343ea6d04
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/xaos/default.nix | 34 +++++++++------------
 pkgs/top-level/all-packages.nix             |  3 +-
 2 files changed, 16 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/graphics/xaos/default.nix b/pkgs/applications/graphics/xaos/default.nix
index 7e01d3847d56..44c8313d9c3a 100644
--- a/pkgs/applications/graphics/xaos/default.nix
+++ b/pkgs/applications/graphics/xaos/default.nix
@@ -1,34 +1,28 @@
-a @ { libXt, libX11, libXext, xextproto, xproto, gsl, aalib, zlib, intltool, gettext, perl, ... }:
-let
-  fetchurl = a.fetchurl;
+{ stdenv, fetchurl, aalib, gsl, libpng, libX11, xproto, libXext
+, xextproto, libXt, zlib, gettext, intltool, perl }:
+
+stdenv.mkDerivation rec {
+  name = "xaos-${version}";
+  version = "3.6";
 
-  version = a.lib.attrByPath ["version"] "3.6" a;
-  buildInputs = with a; [
-    aalib gsl libpng libX11 xproto libXext xextproto
-    libXt zlib gettext intltool perl
-  ];
-in
-rec {
   src = fetchurl {
-    url = "mirror://sourceforge/xaos/xaos-${version}.tar.gz";
+    url = "mirror://sourceforge/xaos/${name}.tar.gz";
     sha256 = "15cd1cx1dyygw6g2nhjqq3bsfdj8sj8m4va9n75i0f3ryww3x7wq";
   };
 
-  inherit buildInputs;
-  configureFlags = [];
-
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["preConfigure" "doConfigure" "doMakeInstall"];
+  buildInputs = [
+    aalib gsl libpng libX11 xproto libXext xextproto
+    libXt zlib gettext intltool perl
+  ];
 
-  preConfigure = a.fullDepEntry (''
+  preConfigure = ''
     sed -e s@/usr/@"$out/"@g -i configure $(find . -name 'Makefile*')
     mkdir -p $out/share/locale
-  '') ["doUnpack" "minInit" "defEnsureDir"];
+  '';
 
-  name = "xaos-" + version;
   meta = {
     homepage = http://xaos.sourceforge.net/;
     description = "Fractal viewer";
-    license = a.stdenv.lib.licenses.gpl2Plus;
+    license = stdenv.lib.licenses.gpl2Plus;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 139959427977..20afb6d585d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13564,7 +13564,8 @@ let
 
   x42-plugins = callPackage ../applications/audio/x42-plugins { };
 
-  xaos = builderDefsPackage (callPackage ../applications/graphics/xaos) {
+  xaos = callPackage ../applications/graphics/xaos {
+    inherit (xlibs) libXt libX11 libXext xextproto xproto;
     libpng = libpng12;
   };
 
