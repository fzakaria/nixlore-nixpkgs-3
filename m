From: "Patrick Callahan" <pxcallahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: fix unicode_start and unicode_stop scripts
Date: Sun, 09 Jul 2017 02:49:14 +0000
Message-ID: <27248.patch.7f585de7cad2@nixpkgs.nixlore.dev>
In-Reply-To: <27248@nixpkgs.nixlore.dev>
References: <27248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27248/commits/7f585de7cad2215f11b43e1a04d1d67288c511ff
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kbd/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
index 6e8893cc37d6..50547f3a2ebe 100644
--- a/pkgs/os-specific/linux/kbd/default.nix
+++ b/pkgs/os-specific/linux/kbd/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, autoreconfHook, gzip, bzip2, pkgconfig, flex, check, pam }:
+{ stdenv, fetchurl, autoreconfHook, gzip, bzip2, pkgconfig, flex, check, pam, coreutils }:
 
 stdenv.mkDerivation rec {
   name = "kbd-${version}";
@@ -27,6 +27,14 @@ stdenv.mkDerivation rec {
         --replace gzip ${gzip}/bin/gzip \
         --replace bzip2 ${bzip2.bin}/bin/bzip2 \
 
+      # Fix the path to the tty command in unicode_start
+      substituteInPlace src/unicode_start \
+        --replace /usr/bin/tty ${coreutils}/bin/tty
+      
+      # Fix the path to the tty command in unicode_start
+      substituteInPlace src/unicode_stop \
+        --replace /usr/bin/tty ${coreutils}/bin/tty
+
       # We get a warning in armv5tel-linux and the fuloong2f, so we
       # disable -Werror in it.
       ${stdenv.lib.optionalString (stdenv.isArm || stdenv.system == "mips64el-linux") ''
