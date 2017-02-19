From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix: Darwin (OSX) doesn't have util-linux
Date: Sun, 19 Feb 2017 00:09:10 +0000
Message-ID: <22973.patch.f9fe7c6dab56@nixpkgs.nixlore.dev>
In-Reply-To: <22973@nixpkgs.nixlore.dev>
References: <22973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22973/commits/f9fe7c6dab56b949ab41083157f367d9c63c4954
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

util-linux cowardly refuses to install on all platforms. Therefore we
cannot rely on it for external dependancies, in particular luuid.
e2fsprogs won't configure without the luuid dependancy being satisfied.
---
 pkgs/tools/filesystems/e2fsprogs/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
index c44c92efae00..a2a67f9597ee 100644
--- a/pkgs/tools/filesystems/e2fsprogs/default.nix
+++ b/pkgs/tools/filesystems/e2fsprogs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, libuuid }:
+{ stdenv, fetchurl, pkgconfig, libuuid, gettext }:
 
 stdenv.mkDerivation rec {
   name = "e2fsprogs-1.43.4";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   outputs = [ "bin" "dev" "out" "man" ];
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libuuid ];
+  buildInputs = [ libuuid gettext ];
 
   crossAttrs = {
     preConfigure = ''
@@ -20,9 +20,10 @@ stdenv.mkDerivation rec {
   };
 
   configureFlags = [
-    "--enable-elf-shlibs" "--enable-symlink-install" "--enable-relative-symlinks"
+    (if stdenv.isLinux then "--enable-elf-shlibs" "--enable-symlink-install" "--enable-relative-symlinks"
     # libuuid, libblkid, uuidd and fsck are in util-linux-ng (the "libuuid" dependency).
     "--disable-libuuid" "--disable-uuidd" "--disable-libblkid" "--disable-fsck"
+    else "--enable-libuuid --disable-e2initrd-helper")
   ];
 
   # hacky way to make it install *.pc
