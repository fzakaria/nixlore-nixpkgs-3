From: =?utf-8?q?Sebasti=C3=A1n_Bernardo_Galkin?= <paraseba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixup zfs python scripts
Date: Wed, 21 Jan 2015 18:03:07 +0000
Message-ID: <5890.patch.3c049072061f@nixpkgs.nixlore.dev>
In-Reply-To: <5890@nixpkgs.nixlore.dev>
References: <5890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5890/commits/3c049072061fa903644bf505d98bac74c682c1df
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs ships with a couple of python scripts that needed shebang rewriting. Adding
python as a build dependency enables fixup to do the rewrite. This change
complements 390c838c7fd9e21266b33d00da91ffa3d7a3e706 by applying the same to the
git derivation.
---
 pkgs/os-specific/linux/zfs/git.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/git.nix b/pkgs/os-specific/linux/zfs/git.nix
index 21a580136d56..89f5cb9a2ad4 100644
--- a/pkgs/os-specific/linux/zfs/git.nix
+++ b/pkgs/os-specific/linux/zfs/git.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, kernel, spl_git, perl, autoconf, automake, libtool, zlib, libuuid, coreutils, utillinux }:
+{ stdenv, fetchgit, kernel, spl_git, perl, python, autoconf, automake, libtool, zlib, libuuid, coreutils, utillinux }:
 
 stdenv.mkDerivation {
   name = "zfs-0.6.4-${kernel.version}";
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     ./nix-build-git.patch
   ];
 
-  buildInputs = [ spl_git perl autoconf automake libtool zlib libuuid coreutils ];
+  buildInputs = [ spl_git perl python autoconf automake libtool zlib libuuid coreutils ];
 
   # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
   NIX_CFLAGS_LINK = "-lgcc_s";
