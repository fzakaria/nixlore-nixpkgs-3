From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/67] rocmPackages_10.rocm-core: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:48 +0000
Message-ID: <598757.patch.5070ea3d6a28@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/5070ea3d6a280abae53933da0f04ccf9eb5ad4af
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130448.K7son_7bCZ4Q6MgeYFfqktcCqndCY_qfgFlOyc7qg-o@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/rocm-core/default.nix     | 20 ++++++++++++-------
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index e6adb0c2edfa..7e8a6fc95dd3 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -49,7 +49,7 @@ let
     // {
       #  rocm-cmake = self.callPackage ./rocm-cmake { stdenv = origStdenv; };
 
-      #  rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
+      rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
 
       #  rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
 
diff --git a/pkgs/development/rocm-modules/10/rocm-core/default.nix b/pkgs/development/rocm-modules/10/rocm-core/default.nix
index 861c6107935e..eeafa0646bda 100644
--- a/pkgs/development/rocm-modules/10/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-core/default.nix
@@ -13,21 +13,26 @@
 # - provide rocm version info and path to rocm version headers
 # only the last usage makes sense in nixpkgs
 let
-  padIfSingle = s: if lib.stringLength s == 1 then "0${s}" else s;
+  padVersion = version: lib.versions.pad 3 version;
+  buildVersion = version:
+    let
+      padIfSingle = s: if lib.stringLength s == 1 then "0${s}" else s;
+    in
+      "${lib.versions.major version}${padIfSingle (lib.versions.minor version)}${padIfSingle (lib.versions.patch version)}";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocm-core"
       "shared"
     ];
-    hash = "sha256-Y3WuDwruD5zKN2epwfUCZAGq5vgxCT27awJN8JxmOsY=";
+    hash = "sha256-7rPhCKGi5vcx3LsqnffCZK6n1lL5hjzMreot2gk/v+c=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocm-core";
 
@@ -37,13 +42,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   env = {
-    ROCM_LIBPATCH_VERSION = "${lib.versions.major finalAttrs.version}${padIfSingle (lib.versions.minor finalAttrs.version)}${padIfSingle (lib.versions.patch finalAttrs.version)}";
+    ROCM_VERSION="${padVersion finalAttrs.version}";
+    ROCM_LIBPATCH_VERSION = buildVersion (finalAttrs.env.ROCM_VERSION);
     BUILD_ID = "nixpkgs-${finalAttrs.env.ROCM_LIBPATCH_VERSION}";
     ROCM_BUILD_ID = "${finalAttrs.env.BUILD_ID}";
   };
   cmakeFlags = [
     "-DROCM_LIBPATCH_VERSION=${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
-    "-DROCM_VERSION=${finalAttrs.version}"
+    "-DROCM_VERSION=${finalAttrs.env.ROCM_VERSION}"
     "-DBUILD_ID=${finalAttrs.env.BUILD_ID}"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
@@ -52,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   setupHook = writeText "setupHook.sh" ''
-    export ROCM_VERSION="${finalAttrs.version}"
+    export ROCM_VERSION="${finalAttrs.env.ROCM_VERSION}"
     export ROCM_LIBPATCH_VERSION="${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
     export ROCM_BUILD_ID="${finalAttrs.env.ROCM_BUILD_ID}"
   '';
