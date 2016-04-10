From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] ispc: fix one error by adding glibc32
Date: Sun, 10 Apr 2016 18:45:42 +0000
Message-ID: <14575.patch.9cb9a6b5097d@nixpkgs.nixlore.dev>
In-Reply-To: <14575@nixpkgs.nixlore.dev>
References: <14575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14575/commits/9cb9a6b5097d2de18ff8a0e62e441f9e61d3efec
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm linking errors remain
---
 pkgs/development/compilers/ispc/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix             | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
index 08f0d7e06b13..1ca22c564352 100644
--- a/pkgs/development/compilers/ispc/default.nix
+++ b/pkgs/development/compilers/ispc/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchFromGitHub, which, m4, python, bison, flex, llvmPackages}:
+{ stdenv, fetchFromGitHub, which, m4, python, bison, flex, llvmPackages, glibc32 }:
 
 # TODO: patch LLVM so Knights Landing works better (patch included in ispc github)
 
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     flex
     llvm
     clang
+    glibc32
   ];
 
   # https://github.com/ispc/ispc/pull/1190
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f4991542410..42aa63c6d21b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7107,6 +7107,7 @@ let
 
   ispc = callPackage ../development/compilers/ispc {
     llvmPackages = llvmPackages_37;
+    glibc32 = pkgsi686Linux.glibc;
   };
 
   itk = callPackage ../development/libraries/itk {
