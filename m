From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openocd: use external jimtcl and libjaylink
Date: Sat, 10 Sep 2016 19:46:06 +0000
Message-ID: <18492.patch.b6f75db49943@nixpkgs.nixlore.dev>
In-Reply-To: <18492@nixpkgs.nixlore.dev>
References: <18492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18492/commits/b6f75db499432764b03bbfcaf5fda9408818279f
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/libjaylink/default.nix          |  8 ++++----
 .../development/tools/misc/openocd/default.nix | 18 +++++++++++++-----
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/misc/libjaylink/default.nix b/pkgs/development/tools/misc/libjaylink/default.nix
index faf52b5610d0..6fb809c1bfbe 100644
--- a/pkgs/development/tools/misc/libjaylink/default.nix
+++ b/pkgs/development/tools/misc/libjaylink/default.nix
@@ -10,11 +10,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ autoreconfHook pkgconfig libusb ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Shared library written in C to access SEGGER J-Link and compatible devices";
     homepage = http://git.zapb.de/libjaylink.git;
-    license = stdenv.lib.licenses.gpl2plus;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = with stdenv.lib.maintainers; [ elitak ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ elitak ];
   };
 }
diff --git a/pkgs/development/tools/misc/openocd/default.nix b/pkgs/development/tools/misc/openocd/default.nix
index ea52fff64ccb..175eb1b57370 100644
--- a/pkgs/development/tools/misc/openocd/default.nix
+++ b/pkgs/development/tools/misc/openocd/default.nix
@@ -1,17 +1,20 @@
-{ stdenv, fetchurl, libftdi, libusb1, pkgconfig, hidapi }:
-
-stdenv.mkDerivation rec {
-  name = "openocd-${version}";
+{ stdenv, fetchurl, libftdi, libusb1, pkgconfig, hidapi, jimtcl, libjaylink }:
+let
   version = "0.9.0";
+in
+stdenv.mkDerivation {
+  name = "openocd-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/openocd/openocd-${version}.tar.bz2";
     sha256 = "0hzlnm19c4b35vsxs6ik94xbigv3ykdgr8gzrdir6sqmkan44w43";
   };
 
-  buildInputs = [ libftdi libusb1 pkgconfig hidapi ];
+  buildInputs = [ libftdi libusb1 pkgconfig hidapi jimtcl libjaylink ];
 
   configureFlags = [
+    "--disable-internal-jimtcl"
+    "--disable-internal-libjaylink"
     "--enable-jtag_vpi"
     "--enable-usb_blaster_libftdi"
     "--enable-amtjtagaccel"
@@ -24,6 +27,11 @@ stdenv.mkDerivation rec {
     "--enable-remote-bitbang"
   ];
 
+  # FIXME HACK since inputs from jimctl arent being propagated properly?!
+  preConfigure = ''
+    export LIBS="-lreadline -lSDL -lSDL_gfx -lsqlite3"
+  '';
+
   postInstall = ''
     mkdir -p "$out/etc/udev/rules.d"
     ln -s "$out/share/openocd/contrib/99-openocd.rules" "$out/etc/udev/rules.d/99-openocd.rules"
