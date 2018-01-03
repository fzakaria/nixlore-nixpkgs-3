From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvm 4,5: clarify naming of builds only used for manpages
Date: Wed, 03 Jan 2018 15:59:34 +0000
Message-ID: <33377.patch.e4c526b6f476@nixpkgs.nixlore.dev>
In-Reply-To: <33377@nixpkgs.nixlore.dev>
References: <33377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33377/commits/e4c526b6f47646c0802574d57e3d473d4d7e5527
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids clutter/confusion when using `nix-env -qaP` or similar,
making it clear what to install for `llvm` or `clang`.

While these builds do contain full llvm/clang,
only the `.man` output is used.
---
 pkgs/development/compilers/llvm/4/clang/default.nix | 3 ++-
 pkgs/development/compilers/llvm/4/llvm.nix          | 3 ++-
 pkgs/development/compilers/llvm/5/clang/default.nix | 3 ++-
 pkgs/development/compilers/llvm/5/llvm.nix          | 3 ++-
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/4/clang/default.nix b/pkgs/development/compilers/llvm/4/clang/default.nix
index 8d40ee3c8aa2..5537b67fcd94 100644
--- a/pkgs/development/compilers/llvm/4/clang/default.nix
+++ b/pkgs/development/compilers/llvm/4/clang/default.nix
@@ -5,8 +5,9 @@
 
 let
   gcc = if stdenv.cc.isGNU then stdenv.cc.cc else stdenv.cc.cc.gcc;
+  mantag = stdenv.lib.optionalString enableManpages "-manpages";
   self = stdenv.mkDerivation {
-    name = "clang-${version}";
+    name = "clang${mantag}-${version}";
 
     unpackPhase = ''
       unpackFile ${fetch "cfe" "16vnv3msnvx33dydd17k2cq0icndi1a06bg5vcxkrhjjb1rqlwv1"}
diff --git a/pkgs/development/compilers/llvm/4/llvm.nix b/pkgs/development/compilers/llvm/4/llvm.nix
index 33147b07599c..1a8cc9920b5e 100644
--- a/pkgs/development/compilers/llvm/4/llvm.nix
+++ b/pkgs/development/compilers/llvm/4/llvm.nix
@@ -27,8 +27,9 @@ let
   # Used when creating a version-suffixed symlink of libLLVM.dylib
   shortVersion = with stdenv.lib;
     concatStringsSep "." (take 2 (splitString "." release_version));
+  mantag = stdenv.lib.optionalString enableManpages "-manpages";
 in stdenv.mkDerivation rec {
-  name = "llvm-${version}";
+  name = "llvm${mantag}-${version}";
 
   unpackPhase = ''
     unpackFile ${src}
diff --git a/pkgs/development/compilers/llvm/5/clang/default.nix b/pkgs/development/compilers/llvm/5/clang/default.nix
index b003d2f334ac..ea574150c7bc 100644
--- a/pkgs/development/compilers/llvm/5/clang/default.nix
+++ b/pkgs/development/compilers/llvm/5/clang/default.nix
@@ -5,8 +5,9 @@
 
 let
   gcc = if stdenv.cc.isGNU then stdenv.cc.cc else stdenv.cc.cc.gcc;
+  mantag = stdenv.lib.optionalString enableManpages "-manpages";
   self = stdenv.mkDerivation {
-    name = "clang-${version}";
+    name = "clang${mantag}-${version}";
 
     unpackPhase = ''
       unpackFile ${fetch "cfe" "1zyh4dggxd55lnfg73c8fybnkssqcaa6bq2h4bzimnnj1jdnqpqk"}
diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
index 6c7fd9eb0a38..6ced926d1cf4 100644
--- a/pkgs/development/compilers/llvm/5/llvm.nix
+++ b/pkgs/development/compilers/llvm/5/llvm.nix
@@ -27,8 +27,9 @@ let
   # Used when creating a version-suffixed symlink of libLLVM.dylib
   shortVersion = with stdenv.lib;
     concatStringsSep "." (take 2 (splitString "." release_version));
+  mantag = stdenv.lib.optionalString enableManpages "-manpages";
 in stdenv.mkDerivation rec {
-  name = "llvm-${version}";
+  name = "llvm${mantag}-${version}";
 
   unpackPhase = ''
     unpackFile ${src}
