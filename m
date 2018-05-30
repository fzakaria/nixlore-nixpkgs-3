From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] what the hell am I doing, go to sleep already
Date: Wed, 30 May 2018 17:07:39 +0000
Message-ID: <41264.patch.548b12edf8e8@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/548b12edf8e834b6886a73b61bfc9647daca620c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/castxml/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix            | 6 ++++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
index c0587ee50d78..92c414e7b280 100644
--- a/pkgs/development/tools/castxml/default.nix
+++ b/pkgs/development/tools/castxml/default.nix
@@ -24,11 +24,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     cmake
-    llvmPackages.clang-unwrapped
+    # need to keep it for cmake to find the LLVM_DIR
     llvmPackages.llvm
   ] ++ stdenv.lib.optionals withMan [ pythonPackages.sphinx ];
 
-  propagatedbuildInputs = [ llvmPackages.libclang
+  propagatedbuildInputs = [
+    llvmPackages.libclang
     llvmPackages.libcxx
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21a1f92e2d0c..b3d5f4d5d57b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -113,7 +113,8 @@ with pkgs;
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
   castxml = callPackage ../development/tools/castxml {
-     stdenv = clangStdenv;
+    # stdenv = llvmPackages.libcxxStdenv; # fails
+    stdenv = clangStdenv;
   };
 
   cmark = callPackage ../development/libraries/cmark { };
@@ -21723,8 +21724,9 @@ with pkgs;
 #/nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/ext/hash_map:60:10: fatal error: 'backward_warning.h' file not found
 ##include "backward_warning.h"
 #         ^~~~~~~~~~~~~~~~~~~~
+    stdenv = llvmPackages.libcxxStdenv; # fails
 
-#        stdenv = clangStdenv;
+       # stdenv = clangStdenv;
   };
 
   root = callPackage ../applications/science/misc/root {
