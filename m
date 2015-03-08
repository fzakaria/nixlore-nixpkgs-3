From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-uhc: Remove explicit dependency on binary
Date: Sun, 08 Mar 2015 12:35:43 +0000
Message-ID: <6711.patch.2eacaa856b71@nixpkgs.nixlore.dev>
In-Reply-To: <6711@nixpkgs.nixlore.dev>
References: <6711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6711/commits/2eacaa856b71035607041587641037b58914546a
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/uhc/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/uhc/default.nix b/pkgs/development/compilers/uhc/default.nix
index b3126c6604bc..ce3f805bec32 100644
--- a/pkgs/development/compilers/uhc/default.nix
+++ b/pkgs/development/compilers/uhc/default.nix
@@ -1,9 +1,9 @@
 { stdenv, coreutils, fetchgit, m4, libtool, clang, ghcWithPackages,
   shuffle,
-  binary, hashable, mtl, network, uhc-util, uulib
+  hashable, mtl, network, uhc-util, uulib
 }:
 
-let wrappedGhc = ghcWithPackages ( self: [binary hashable mtl network uhc-util uulib] );
+let wrappedGhc = ghcWithPackages ( self: [hashable mtl network uhc-util uulib] );
 in stdenv.mkDerivation rec {
   version = "1.1.8.7";
   name = "uhc-${version}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79423f3f4d66..cdd2318a6708 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3514,7 +3514,7 @@ let
   uhc = callPackage ../development/compilers/uhc/default.nix ({
     stdenv = clangStdenv;
     ghcWithPackages = haskellngPackages.ghcWithPackages;
-    inherit (haskellngPackages) shuffle binary hashable mtl network uhc-util uulib;
+    inherit (haskellngPackages) shuffle hashable mtl network uhc-util uulib;
   });
 
   gcc-arm-embedded-4_7 = callPackage_i686 ../development/compilers/gcc-arm-embedded {
