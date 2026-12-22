From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aflplusplus: remove IFD when withNyx is enabled, set sourceRoot in nix
Date: Tue, 22 Dec 2026 13:07:26 +0000
Message-ID: <605980.patch.2ab7fb89fecb@nixpkgs.nixlore.dev>
In-Reply-To: <605980@nixpkgs.nixlore.dev>
References: <605980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605980/commits/2ab7fb89fecb2a9aa45d02301e57f03a551eb947
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222130726.kLHXByu0JcbfNsN1mRU8cxQbixejzo-QGZkYM9FZkKU@z>

---
 .../aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix  | 12 ++++--------
 .../aflplusplus/nyx_mode/libnyx/libnyx.nix      | 17 +++++++----------
 .../aflplusplus/nyx_mode/packer/packer.nix      | 15 +++++----------
 3 files changed, 16 insertions(+), 28 deletions(-)

diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix b/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix
index ee4e9bcb1ba6..e157eee7f1a0 100644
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
+  name = "aflplusplus-${aflplusplus.version}-qemu-nyx";
 
   src = aflplusplus.src;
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
index b55b6cfc90b6..94261c094654 100644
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
+  name = "aftlplusplus-${aflplusplus.version}-libnyx";
 
   src = aflplusplus.src;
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
index a91a24b0cc28..d62ff9ce1c10 100644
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
+  name = "aflplusplus-${aflplusplus.version}-nyx-packer";
 
   src = aflplusplus.src;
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
