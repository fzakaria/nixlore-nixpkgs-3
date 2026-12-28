From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swiftPackages: rely on CMake for Darwin header padding
Date: Mon, 28 Dec 2026 14:38:29 +0000
Message-ID: <608516.patch.9940a43f8ec4@nixpkgs.nixlore.dev>
In-Reply-To: <608516@nixpkgs.nixlore.dev>
References: <608516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608516/commits/9940a43f8ec4df5439511c2874db65cc276e2b3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12d1e303bc9f39c920d9808c0d881713c7899ef5)
---
 .../compilers/swift/by-name/sw/swift-build/package.nix      | 3 ---
 .../swift/by-name/sw/swift-collections/package.nix          | 6 ------
 .../compilers/swift/by-name/sw/swift-driver/package.nix     | 2 --
 .../compilers/swift/by-name/sw/swiftc/package.nix           | 5 -----
 .../compilers/swift/by-name/sw/swiftpm/package.nix          | 3 ---
 5 files changed, 19 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 5ebf3068f456..d3e8dbd3a35b 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -163,9 +163,6 @@ stdenv.mkDerivation (finalAttrs: {
     swift-tools-support-core
   ];
 
-  # Needed for `fixDarwinDylibNames` to work.
-  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
-
   postInstall = ''
     mkdir -p "''${!outputLib}/libexec"
     mv "''${!outputBin}/bin/SWBBuildServiceBundle" "''${!outputLib}/libexec/SWBBuildServiceBundle"
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
index 9f13abf0adb4..a7095f1aa9b7 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
@@ -33,12 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    # Avoid the following error when running `install_name_tool`:
-    #    changing install names or rpaths can't be redone for: <some exe> (for architecture arm64) because larger updated load commands do not fit
-    NIX_LDFLAGS = "-headerpad_max_install_names";
-  };
-
   cmakeFlags = [
     # Defaults to not building shared libs on Linux.
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix
index 8dcaa8c0d8da..5f58ddf76e4f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix
@@ -68,8 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     swift-tools-support-core
   ];
 
-  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
-
   postInstall = ''
     mkdir -p "''${!outputDev}/lib/swift/${swiftPlatform}" "''${!outputLib}/lib"
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index f73776fdc387..706a5503ac9e 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -327,11 +327,6 @@ stdenv.mkDerivation (finalAttrs: {
       # dependent packages to require a linker plugin to read the LLVM bitcode.
       ++ lib.optionals (bootstrapStage == 2 && stdenv.hostPlatform.isElf) [ "-ffat-lto-objects" ]
     );
-  }
-  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    # Avoid the following error when running `install_name_tool`:
-    #    changing install names or rpaths can't be redone for: <some exe> (for architecture arm64) because larger updated load commands do not fit
-    NIX_LDFLAGS = "-headerpad_max_install_names";
   };
 
   preConfigure =
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
index 4e8b8e7ff757..272ce1685d24 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
@@ -109,9 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  # Needed for rpath fixups to work on Darwin.
-  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
-
   preConfigure = ''
     appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
     appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
