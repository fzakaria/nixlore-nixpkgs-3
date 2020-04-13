From: "Christine Dodrill" <me@christine.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zig: apply suggestion from @cole-h
Date: Mon, 13 Apr 2020 22:41:59 +0000
Message-ID: <85183.patch.24b3158efca8@nixpkgs.nixlore.dev>
In-Reply-To: <85183@nixpkgs.nixlore.dev>
References: <85183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85183/commits/24b3158efca85b551cf86b48320d231466c4f594
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index d88314e21804..20ce0b5ff5ee 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, llvmPackages, libxml2, zlib }:
+{ stdenv, fetchFromGitHub, cmake, llvmPackages, libxml2, zlib, substituteAll }:
 
 llvmPackages.stdenv.mkDerivation rec {
   version = "0.6.0";
@@ -20,12 +20,12 @@ llvmPackages.stdenv.mkDerivation rec {
     zlib
   ];
 
-  patches = [ ./llvm10_polly.patch ];
-
-  postPatch = ''
-    export llvm_extras=-Wl,${llvmPackages.llvm}/lib/LLVMPolly.so
-    substituteAllInPlace CMakeLists.txt
-  '';
+  patches = [
+    (substituteAll {
+        src = ./llvm10_polly.patch;
+        llvm_extras = "-Wl,${llvmPackages.llvm}/lib/LLVMPolly.so";
+    })
+  ];
 
   preBuild = ''
     export HOME=$TMPDIR;
