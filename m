From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell.compiler.ghc{902,966Debian,984}Binary: remove unused arguments
Date: Fri, 25 Dec 2026 13:37:36 +0000
Message-ID: <607219.patch.fac27995cae8@nixpkgs.nixlore.dev>
In-Reply-To: <607219@nixpkgs.nixlore.dev>
References: <607219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607219/commits/fac27995cae8bb95c73bda6b619b3f14d9e5d7aa
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.0.2-binary.nix        | 1 -
 pkgs/development/compilers/ghc/9.6.6-debian-binary.nix | 3 ---
 pkgs/development/compilers/ghc/9.8.4-binary.nix        | 7 -------
 3 files changed, 11 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.0.2-binary.nix b/pkgs/development/compilers/ghc/9.0.2-binary.nix
index f0e943da0a1c..b54840ffe968 100644
--- a/pkgs/development/compilers/ghc/9.0.2-binary.nix
+++ b/pkgs/development/compilers/ghc/9.0.2-binary.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   perl,
-  gcc,
   ncurses5,
   ncurses6,
   gmp,
diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
index 594c200811c0..db49b4457834 100644
--- a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
+++ b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
@@ -3,11 +3,8 @@
   stdenv,
   fetchurl,
   perl,
-  gcc,
-  ncurses5,
   ncurses6,
   gmp,
-  libiconv,
   numactl,
   libffi,
   coreutils,
diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
index 7984b5e9a36c..ad87c8962881 100644
--- a/pkgs/development/compilers/ghc/9.8.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.8.4-binary.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   perl,
-  gcc,
   ncurses6,
   gmp,
   libiconv,
@@ -11,12 +10,6 @@
   libffi,
   coreutils,
   targetPackages,
-
-  # minimal = true; will remove files that aren't strictly necessary for
-  # regular builds and GHC bootstrapping.
-  # This is "useful" for staying within hydra's output limits for at least the
-  # aarch64-linux architecture.
-  minimal ? false,
 }:
 
 # Prebuilt only does native
