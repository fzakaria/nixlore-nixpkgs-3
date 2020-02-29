From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] WIP: first shot at building on macOS
Date: Sat, 29 Feb 2020 03:35:29 +0000
Message-ID: <81347.patch.f81244b2df47@nixpkgs.nixlore.dev>
In-Reply-To: <81347@nixpkgs.nixlore.dev>
References: <81347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81347/commits/f81244b2df47e13131ed97d663e849a747aba230
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wasilibc/default.nix | 13 ++++++++++---
 pkgs/top-level/all-packages.nix                 |  3 ++-
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index fb8c0e0fa215..f9c12cff235b 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -1,13 +1,18 @@
 { stdenv, fetchFromGitHub, lib }:
 
 stdenv.mkDerivation {
-  name = "wasilibc-20190712";
+  name = "wasilibc-20200227";
   src = fetchFromGitHub {
     owner = "CraneStation";
     repo = "wasi-libc";
-    rev = "8df0d4cd6a559b58d4a34b738a5a766b567448cf";
-    sha256 = "1n4gvgzacpagar2mx8g9950q0brnhwz7jg2q44sa5mnjmlnkiqhh";
+    rev = "d9066a87c04748e7381695eaf01cc5c9a9c3003b";
+    sha256 = "0103bm6arj18sf8bm9lgj3b64aa2znflpjwca33jm83jpbf8h0ry";
   };
+
+  preBuild = ''
+    makeFlagsArray=( WASM_CFLAGS="-isystem sysroot/include -isystem ../sysroot/include" )
+  '';
+
   makeFlags = [
     "WASM_CC=${stdenv.cc.targetPrefix}cc"
     "WASM_NM=${stdenv.cc.targetPrefix}nm"
@@ -15,6 +20,8 @@ stdenv.mkDerivation {
     "INSTALL_DIR=${placeholder "out"}"
   ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     mv $out/lib/*/* $out/lib
     ln -s $out/share/wasm32-wasi/undefined-symbols.txt $out/lib/wasi.imports
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc405432704d..9e374f42f37d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11984,7 +11984,8 @@ in
     else null;
 
   wasilibc = callPackage ../development/libraries/wasilibc {
-    stdenv = crossLibcStdenv;
+    # stdenv = crossLibcStdenv;
+    stdenv = llvmPackages_10.stdenv;
   };
 
   # Only supported on Linux, using glibc
