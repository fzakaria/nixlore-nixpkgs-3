From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig: fix FC_ARCHITECTURE to match use elsewhere
Date: Sun, 27 Jan 2019 21:48:39 +0000
Message-ID: <54733.patch.5c9ff33c0ad7@nixpkgs.nixlore.dev>
In-Reply-To: <54733@nixpkgs.nixlore.dev>
References: <54733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54733/commits/5c9ff33c0ad7a6a063100d510d29240d8aea2dce
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As-is we force it to be something like "x86_64"
instead of "le64" generally used on this platform.

This causes our software to interact badly with software
using the other (default!) values.
Small bonus: all le64 platforms can use same cache, maybe.
---
 .../development/libraries/fontconfig/2.10.nix | 11 +++---
 .../libraries/fontconfig/default.nix          |  5 ++-
 .../libraries/fontconfig/fc-arch.nix          | 36 +++++++++++++++++++
 3 files changed, 44 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/libraries/fontconfig/fc-arch.nix

diff --git a/pkgs/development/libraries/fontconfig/2.10.nix b/pkgs/development/libraries/fontconfig/2.10.nix
index 1d66735569d5..ff9d32b84a4d 100644
--- a/pkgs/development/libraries/fontconfig/2.10.nix
+++ b/pkgs/development/libraries/fontconfig/2.10.nix
@@ -1,8 +1,11 @@
 { stdenv, fetchurl, pkgconfig, freetype, expat
 }:
-
+let
+  FC_ARCHITECTURE = import ./fc-arch.nix { platform = stdenv.hostPlatform; };
+in
 stdenv.mkDerivation rec {
-  name = "fontconfig-2.10.2";
+  name = "fontconfig-${version}";
+  version = "2.10.2";
 
   src = fetchurl {
     url = "http://fontconfig.org/release/${name}.tar.bz2";
@@ -16,13 +19,11 @@ stdenv.mkDerivation rec {
   buildInputs = [ expat ];
 
   configureFlags = [
-    "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
+    "--with-arch=${FC_ARCHITECTURE}"
     "--sysconfdir=/etc"
     "--with-cache-dir=/var/cache/fontconfig"
     "--disable-docs"
     "--with-default-fonts="
-  ] ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index f730e3e3408f..f09bbe60cbf9 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -15,6 +15,7 @@
 
 let
   configVersion = "2.11"; # bump whenever fontconfig breaks compatibility with older configurations
+  FC_ARCHITECTURE = import ./fc-arch.nix { platform = stdenv.hostPlatform; };
 in
 stdenv.mkDerivation rec {
   name = "fontconfig-${version}";
@@ -39,13 +40,11 @@ stdenv.mkDerivation rec {
   buildInputs = [ expat ];
 
   configureFlags = [
-    "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
+    "--with-arch=${FC_ARCHITECTURE}"
     "--with-cache-dir=/var/cache/fontconfig" # otherwise the fallback is in $out/
     "--disable-docs"
     # just <1MB; this is what you get when loading config fails for some reason
     "--with-default-fonts=${dejavu_fonts.minimal}"
-  ] ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/fontconfig/fc-arch.nix b/pkgs/development/libraries/fontconfig/fc-arch.nix
new file mode 100644
index 000000000000..b221ef6a48b5
--- /dev/null
+++ b/pkgs/development/libraries/fontconfig/fc-arch.nix
@@ -0,0 +1,36 @@
+{ platform }:
+
+## commit 1845f3100d15927cc536bc3d38f140c139fb5614
+## Author: Behdad Esfahbod <behdad@behdad.org>
+## Date:   Wed Nov 18 14:39:34 2009 -0500
+## 
+##     [fc-arch] Rename architecture names to better reflect what they are
+## 
+##     We only care about three properties in the arch:
+## 
+##       - endianness
+##       - pointer size
+##       - for 32-bit archs, whether double is aligned on 4 or 8 bytes
+## 
+##     This leads to the following 6 archs (old name -> new name):
+## 
+##             x86    -> le32d4
+##             mipsel -> le32d8
+##             x86-64 -> le64
+##             m68k   -> be32d4
+##             ppc    -> be32d8
+##             ppc64  -> be64
+
+
+# TODO: Handle double alignment
+
+let
+  cpu = platform.parsed.cpu;
+  endian = {
+    littleEndian = "le";
+    bigEndian = "be";
+  }."${cpu.significantByte.name}" or (throw "unhandled endianness");
+  FC_ARCHITECTURE = endian + (toString cpu.bits);
+
+in
+  FC_ARCHITECTURE
