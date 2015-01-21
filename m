From: =?utf-8?q?Sebasti=C3=A1n_Bernardo_Galkin?= <paraseba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixup zfs python scripts
Date: Wed, 21 Jan 2015 07:57:38 +0000
Message-ID: <5882.patch.390c838c7fd9@nixpkgs.nixlore.dev>
In-Reply-To: <5882@nixpkgs.nixlore.dev>
References: <5882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5882/commits/390c838c7fd9e21266b33d00da91ffa3d7a3e706
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs ships with a couple of python scripts that needed shebang rewriting. Adding
python as a build dependency enables fixup to do the rewrite.
---
 pkgs/os-specific/linux/zfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index a893154b9365..511b167d358f 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, kernel, spl, perl, autoconf, automake, libtool, zlib, libuuid, coreutils, utillinux }:
+{ stdenv, fetchFromGitHub, kernel, spl, perl, python, autoconf, automake, libtool, zlib, libuuid, coreutils, utillinux }:
 
 stdenv.mkDerivation rec {
   name = "zfs-${version}-${kernel.version}";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     ./nix-build.patch # Remove in >=0.6.4
   ];
 
-  buildInputs = [ spl perl autoconf automake libtool zlib libuuid coreutils ];
+  buildInputs = [ spl perl python autoconf automake libtool zlib libuuid coreutils ];
 
   # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
   NIX_CFLAGS_LINK = "-lgcc_s";
