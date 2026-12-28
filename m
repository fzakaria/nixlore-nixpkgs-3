From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alive2: fix build and enable checks
Date: Mon, 28 Dec 2026 01:43:14 +0000
Message-ID: <608292.patch.dc75ee1e25bc@nixpkgs.nixlore.dev>
In-Reply-To: <608292@nixpkgs.nixlore.dev>
References: <608292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608292/commits/dc75ee1e25bc4b1b12fd9707581de6c03183dd49
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fedi Jamoussi <Fedi.Jamoussi@protonmail.ch>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/al/alive2/package.nix | 46 +++++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
index 907b2201746c..d9bf92fabe9f 100644
--- a/pkgs/by-name/al/alive2/package.nix
+++ b/pkgs/by-name/al/alive2/package.nix
@@ -1,20 +1,28 @@
 {
   lib,
-  clangStdenv,
+  llvmPackages_21,
   fetchFromGitHub,
   re2c,
   z3,
   hiredis,
-  llvm,
   cmake,
   ninja,
+  perl,
+  python3,
   nix-update-script,
 }:
-
-clangStdenv.mkDerivation (finalAttrs: {
+let
+  # pin to llvm_21 as alive2 v21 fails tests on llvm >= 22
+  # unpin when updating to a release matching default llvmPackages
+  llvmPackages = llvmPackages_21;
+in
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "alive2";
   version = "21.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "AliveToolkit";
     repo = "alive2";
@@ -27,12 +35,12 @@ clangStdenv.mkDerivation (finalAttrs: {
     ninja
     re2c
   ];
+
   buildInputs = [
     z3
     hiredis
-    llvm
+    llvmPackages.llvm
   ];
-  strictDeps = true;
 
   cmakeFlags = [
     (lib.cmakeFeature "BUILD_TV" "1")
@@ -42,24 +50,40 @@ clangStdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail '-Werror' "" \
       --replace-fail 'find_package(Git REQUIRED)' ""
+    substituteInPlace scripts/alivecc.in \
+      --replace-fail '@LLVM_BINARY_DIR@/bin/clang' '${lib.getExe' llvmPackages.stdenv.cc "clang"}'
+    substituteInPlace scripts/opt-alive.sh.in \
+      --replace-fail '@LLVM_BINARY_DIR@/bin/opt' '${lib.getExe' llvmPackages.llvm "opt"}'
   '';
 
   env = {
     ALIVE2_HOME = "$PWD";
-    LLVM2_HOME = "${llvm}";
+    LLVM2_HOME = "${llvmPackages.llvm}";
     LLVM2_BUILD = "$LLVM2_HOME/build";
   };
 
+  preConfigure = ''
+    appendToVar cmakeFlags "-DTEST_NTHREADS=$NIX_BUILD_CORES"
+  '';
+
   preBuild = ''
     mkdir -p build
   '';
 
+  doCheck = true;
+  checkTarget = "check";
+  nativeCheckInputs = [
+    perl
+    python3
+  ];
+  preCheck = ''
+    patchShebangs opt-alive-test.sh alivecc alive++
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
-    cp alive $out/bin/
-    cp alive-jobserver $out/bin/
-    cp alive-tv $out/bin/
+    cp alive alive-jobserver alive-tv $out/bin/
     rm -rf $out/bin/CMakeFiles $out/bin/*.o
     runHook postInstall
   '';
@@ -71,8 +95,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AliveToolkit/alive2";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    mainProgram = "alive";
     maintainers = with lib.maintainers; [ shogo ];
     teams = [ lib.teams.ngi ];
-    mainProgram = "alive";
   };
 })
