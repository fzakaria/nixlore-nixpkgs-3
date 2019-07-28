From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: enable cross-compilation to musl libc
Date: Sun, 28 Jul 2019 23:15:46 +0000
Message-ID: <65533.patch.af46f6c65a1a@nixpkgs.nixlore.dev>
In-Reply-To: <65533@nixpkgs.nixlore.dev>
References: <65533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65533/commits/af46f6c65a1aa671619d78021dd565c29cc59d3d
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 59264ca6efad..196d60d54436 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -3,12 +3,21 @@
 , llvm_7, ncurses, darwin, git, cmake, curl, rustPlatform
 , which, libffi, gdb
 , withBundledLLVM ? false
+, buildEnv
 }:
 
 let
   inherit (stdenv.lib) optional optionalString;
   inherit (darwin.apple_sdk.frameworks) Security;
 
+  muslRoot = buildEnv {
+    name = "musl-root";
+    paths = [
+      pkgsBuildTarget.targetPackages.llvmPackages_8.libraries.libunwind
+      pkgsBuildTarget.targetPackages.stdenv.cc.libc
+    ];
+  };
+
   llvmSharedForBuild = pkgsBuildBuild.llvm_7.override { enableSharedLibraries = true; };
   llvmSharedForHost = pkgsBuildHost.llvm_7.override { enableSharedLibraries = true; };
   llvmSharedForTarget = pkgsBuildTarget.llvm_7.override { enableSharedLibraries = true; };
@@ -92,6 +101,8 @@ in stdenv.mkDerivation rec {
     "${setBuild}.llvm-config=${llvmSharedForBuild}/bin/llvm-config"
     "${setHost}.llvm-config=${llvmSharedForHost}/bin/llvm-config"
     "${setTarget}.llvm-config=${llvmSharedForTarget}/bin/llvm-config"
+  ] ++ optional (stdenv.targetPlatform.libc == "musl") [
+    "${setTarget}.musl-root=${muslRoot}"
   ];
 
   # The bootstrap.py will generated a Makefile that then executes the build.
