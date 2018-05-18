From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] llvm5: try crossFlags here too
Date: Fri, 18 May 2018 01:19:12 +0000
Message-ID: <40711.patch.0e43e4f154f1@nixpkgs.nixlore.dev>
In-Reply-To: <40711@nixpkgs.nixlore.dev>
References: <40711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711/commits/0e43e4f154f178f5d5ebbc3c4680e54f93057185
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/5/default.nix |  7 ++++++-
 pkgs/development/compilers/llvm/5/llvm.nix    | 10 +++++++++-
 pkgs/development/compilers/llvm/6/llvm.nix    |  1 -
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
index 13e1d2308f8c..8110e9992340 100644
--- a/pkgs/development/compilers/llvm/5/default.nix
+++ b/pkgs/development/compilers/llvm/5/default.nix
@@ -1,10 +1,11 @@
 { lowPrio, newScope, stdenv, targetPlatform, cmake, libstdcxxHook
 , libxml2, python2, isl, fetchurl, overrideCC, wrapCC, ccWrapperFun
 , darwin
+, buildPackages
 }:
 
 let
-  callPackage = newScope (self // { inherit stdenv cmake libxml2 python2 isl release_version version fetch; });
+  callPackage = newScope (self // { inherit stdenv cmake libxml2 python2 isl release_version version fetch crossFlags; });
 
   release_version = "5.0.1";
   version = release_version; # differentiating these is important for rc's
@@ -13,6 +14,10 @@ let
     url = "http://llvm.org/releases/${release_version}/${name}-${version}.src.tar.xz";
     inherit sha256;
   };
+  crossFlags = import ../cross-flags.nix {
+    inherit (stdenv) lib;
+    buildCC = buildPackages.stdenv.cc;
+  };
 
   compiler-rt_src = fetch "compiler-rt" "1nlmm0b3wpdwxkldqp1klzv3rpqf94q2a248xgqb7aapyhbi9paf";
   clang-tools-extra_src = fetch "clang-tools-extra" "09fjii7w43kvxvsxxs6gig9vz95vnvx1779rqd36h8kksvws3bcs";
diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
index ac575a0bf7aa..cb47991b0238 100644
--- a/pkgs/development/compilers/llvm/5/llvm.nix
+++ b/pkgs/development/compilers/llvm/5/llvm.nix
@@ -17,6 +17,7 @@
 , enableManpages ? false
 , enableSharedLibraries ? true
 , darwin
+, crossFlags
 }:
 
 let
@@ -111,10 +112,17 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_ENABLE_LIBCXX=ON"
     "-DCAN_TARGET_i386=false"
   ]
-  ++ stdenv.lib.optionals stdenv.hostPlatform.isMusl [
+  ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform || stdenv.hostPlatform.isMusl) [
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.targetPlatform.config}"
     "-DTARGET_TRIPLE=${stdenv.targetPlatform.config}"
+  ]
+  ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-DCMAKE_CROSSCOMPILING=ON" # inferred when setting CMAKE_SYSTEM_NAME, but is satisfying to do so explicitly
+    "-DCMAKE_SYSTEM_NAME=Linux" # FIXME: set this appropriately so isn't limited to linux
+
+    # Pass in the set of flags used for "native" configuration
+    "-DCROSS_TOOLCHAIN_FLAGS_NATIVE=${crossFlags}"
   ];
 
   postBuild = ''
diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
index 1cc00aea59fd..934bc7426f02 100644
--- a/pkgs/development/compilers/llvm/6/llvm.nix
+++ b/pkgs/development/compilers/llvm/6/llvm.nix
@@ -27,7 +27,6 @@ let
   # Used when creating a version-suffixed symlink of libLLVM.dylib
   shortVersion = with stdenv.lib;
     concatStringsSep "." (take 2 (splitString "." release_version));
-
 in stdenv.mkDerivation (rec {
   name = "llvm-${version}";
 
