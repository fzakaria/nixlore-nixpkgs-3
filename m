From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] aflplusplus: remove IFD when withNyx is enabled, set sourceRoot in nix
Date: Sat, 21 Nov 2026 12:31:58 +0000
Message-ID: <591265.patch.f23ecaa8ffc5@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/f23ecaa8ffc53424655878f6ff66c792b23654dc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nyx_mode/QEMU-Nyx/qemu-nyx.nix            | 14 +++++---------
 .../aflplusplus/nyx_mode/libnyx/libnyx.nix    | 19 ++++++++-----------
 .../aflplusplus/nyx_mode/packer/packer.nix    | 17 ++++++-----------
 3 files changed, 19 insertions(+), 31 deletions(-)

diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix b/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix
index ee4e9bcb1ba6..b65a027f2767 100644
--- a/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix
+++ b/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  fetchFromGitHub,
   python3,
   pkg-config,
   flex,
@@ -14,14 +13,11 @@
 # this derivation assumes x86_64-linux
 assert stdenv.targetPlatform.system == "x86_64-linux";
 
-stdenv.mkDerivation {
-  version = builtins.readFile (aflplusplus.src + "/nyx_mode/QEMU_NYX_VERSION");
-  pname = "QEMU-Nyx";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aflplusplus-qemu-nyx";
+  inherit (aflplusplus) version src;
 
-  src = aflplusplus.src;
-  postUnpack = ''
-    sourceRoot="$sourceRoot/nyx_mode/QEMU-Nyx"
-  '';
+  sourceRoot = "${finalAttrs.src.name}/nyx_mode/QEMU-Nyx";
 
   # same flags for ./configure as ./compile_qemu_nyx.sh static would set
   configureFlags = [
@@ -74,4 +70,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.x86_64;
     maintainers = with lib.maintainers; [ ekzyis ];
   };
-}
+})
diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix b/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix
index b55b6cfc90b6..ee04a0bbe666 100644
--- a/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix
+++ b/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix
@@ -3,22 +3,19 @@
   stdenv,
   rustPlatform,
   aflplusplus,
-  python3,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  version = builtins.readFile (aflplusplus.src + "/nyx_mode/LIBNYX_VERSION");
-  pname = "libnyx";
+  pname = "aflplusplus-libnyx";
+  inherit (aflplusplus) version src;
 
-  src = aflplusplus.src;
-  postUnpack = ''
-    sourceRoot="$sourceRoot/nyx_mode/libnyx/libnyx"
-    cp ${finalAttrs.cargoDeps.lockFile} "$sourceRoot/Cargo.lock"
-  '';
+  sourceRoot = "${finalAttrs.src.name}/nyx_mode/libnyx/libnyx";
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-  };
+  cargoLock.lockFile = ./Cargo.lock;
+
+  postPatch = ''
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
+  '';
 
   doCheck = false;
 
diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/packer/packer.nix b/pkgs/tools/security/aflplusplus/nyx_mode/packer/packer.nix
index a91a24b0cc28..beae45f1b91f 100644
--- a/pkgs/tools/security/aflplusplus/nyx_mode/packer/packer.nix
+++ b/pkgs/tools/security/aflplusplus/nyx_mode/packer/packer.nix
@@ -1,8 +1,6 @@
 {
   stdenv,
   lib,
-  callPackage,
-  fetchFromGitHub,
   cpio,
   gzip,
   glibc,
@@ -23,14 +21,11 @@ let
     ps.jinja2
   ]);
 in
-stdenv.mkDerivation {
-  version = builtins.readFile (aflplusplus.src + "/nyx_mode/PACKER_VERSION");
-  pname = "nyx-packer";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aflplusplus-nyx-packer";
+  inherit (aflplusplus) version src;
 
-  src = aflplusplus.src;
-  postUnpack = ''
-    sourceRoot="$sourceRoot/nyx_mode/packer"
-  '';
+  sourceRoot = "${finalAttrs.src.name}/nyx_mode/packer";
 
   patches = [
     # this patch does following things:
@@ -148,9 +143,9 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://github.com/nyx-fuzz/packer";
-    description = "image packer for Nyx VMs";
+    description = "Image packer for Nyx VMs";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.x86_64;
     maintainers = with lib.maintainers; [ ekzyis ];
   };
-}
+})
