From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update grub 2.00 to version 2.00.5107 from the bazaar repository.
Date: Sun, 20 Oct 2013 23:04:54 +0000
Message-ID: <1101.patch.7cd800fb0785@nixpkgs.nixlore.dev>
In-Reply-To: <1101@nixpkgs.nixlore.dev>
References: <1101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1101/commits/7cd800fb0785892fe68acc6989626ca990e4b500
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/2.0x.nix   | 28 ++++++++++++++--------------
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
index 919332244670..9ac8b005643f 100644
--- a/pkgs/tools/misc/grub/2.0x.nix
+++ b/pkgs/tools/misc/grub/2.0x.nix
@@ -1,11 +1,12 @@
-{ fetchurl, stdenv, flex, bison, gettext, ncurses, libusb, freetype, qemu
-, devicemapper, EFIsupport ? false }:
+{ fetchurl, fetchbzr, stdenv, autogen, flex, bison, python, autoconf, automake, gettext, ncurses, libusb, freetype, qemu
+, devicemapper, linuxPackages, EFIsupport ? false }:
 
 let
 
   prefix = "grub${if EFIsupport then "-efi" else ""}";
 
   version = "2.00";
+  revision = 5107;
 
   unifont_bdf = fetchurl {
     url = "http://unifoundry.com/unifont-5.1.20080820.bdf.gz";
@@ -15,15 +16,16 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "${prefix}-${version}";
+  name = "${prefix}-${version}.${toString revision}";
 
-  src = fetchurl {
-    url = "mirror://gnu/grub/grub-${version}.tar.xz";
-    sha256 = "0n64hpmsccvicagvr0c6v0kgp2yw0kgnd3jvsyd26cnwgs7c6kkq";
+  src = fetchbzr {
+    url = "bzr://bzr.savannah.gnu.org/grub/trunk/grub";
+    revision = revision;
+    sha256 = "1jbficmrdamqlsxp7sinflnvaa1zq0aafv56fi5lmzn23b454xkc";
   };
 
-  nativeBuildInputs = [ flex bison ];
-  buildInputs = [ ncurses libusb freetype gettext devicemapper ]
+  nativeBuildInputs = [ autogen flex bison python autoconf automake ];
+  buildInputs = [ ncurses libusb freetype gettext devicemapper linuxPackages.zfs ]
     ++ stdenv.lib.optional doCheck qemu;
 
   preConfigure =
@@ -43,14 +45,11 @@ stdenv.mkDerivation rec {
        # See <http://www.mail-archive.com/qemu-devel@nongnu.org/msg22775.html>.
        sed -i "tests/util/grub-shell.in" \
            -e's/qemu-system-i386/qemu-system-x86_64 -nodefaults/g'
-
-       # Fix for building on Glibc 2.16.  Won't be needed once the
-       # gnulib in grub is updated.
-       sed -i '/gets is a security hole/d' grub-core/gnulib/stdio.in.h
     '';
 
   prePatch =
-    '' gunzip < "${unifont_bdf}" > "unifont.bdf"
+    '' sh autogen.sh
+       gunzip < "${unifont_bdf}" > "unifont.bdf"
        sed -i "configure" \
            -e "s|/usr/src/unifont.bdf|$PWD/unifont.bdf|g"
     '';
@@ -62,7 +61,8 @@ stdenv.mkDerivation rec {
                else if stdenv.system == "x86_64-linux" then "x86_64"
                else throw "unsupported EFI firmware architecture";
     in
-      stdenv.lib.optionals EFIsupport
+       [ "--enable-libzfs" ] ++ 
+       stdenv.lib.optionals EFIsupport
         [ "--with-platform=efi" "--target=${arch}" "--program-prefix=" ];
 
   doCheck = false;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b274c4043bc..a0278ef51a59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1033,7 +1033,7 @@ let
     buggyBiosCDSupport = config.grub.buggyBiosCDSupport or true;
   };
 
-  grub2 = callPackage ../tools/misc/grub/2.0x.nix { libusb = libusb1; };
+  grub2 = callPackage ../tools/misc/grub/2.0x.nix { };
 
   grub2_efi = grub2.override { EFIsupport = true; };
 
