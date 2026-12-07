From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/67] rocmPackages_10.hiprt: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:20 +0000
Message-ID: <598757.patch.533f5133b973@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/533f5133b97305087bf579637bc3277911a233d0
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130520.E8LD6PR5WDlWPQDyTMtk61m53c8C_ob_9ejwfNPsTcg@z>

---
 pkgs/development/rocm-modules/10/default.nix      |  2 +-
 .../development/rocm-modules/10/hiprt/default.nix | 15 +++++++++++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index e1ff126a719c..f1562d0129a7 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -133,7 +133,7 @@ let
 
       #hipfft = self.callPackage ./hipfft { };
 
-      #hiprt = self.callPackage ./hiprt { };
+      hiprt = self.callPackage ./hiprt { };
 
       tensile = pyPackages.callPackage ./tensile {
         inherit (self)
diff --git a/pkgs/development/rocm-modules/10/hiprt/default.nix b/pkgs/development/rocm-modules/10/hiprt/default.nix
index f3d0d9b64abd..75af7e9fafc3 100644
--- a/pkgs/development/rocm-modules/10/hiprt/default.nix
+++ b/pkgs/development/rocm-modules/10/hiprt/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiprt";
-  version = "3.0.3.a1525e7";
+  version = "3.2.0.ccf3068";
 
   src = fetchFromGitHub {
     owner = "GPUOpen-LibrariesAndSDKs";
     repo = "HIPRT";
     tag = finalAttrs.version;
-    hash = "sha256-7r7KO+WuXOeQQhYLYpJRrD4ZqVsBOqaD2NGD15CWnoo=";
+    hash = "sha256-MvkIO9wbivG7vhyGCsNdrNuCOVgU783aWXR5vl9/t4M=";
   };
 
   postPatch = ''
@@ -25,6 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         'COMMAND ''${CMAKE_CURRENT_SOURCE_DIR}/tools/bakeKernel.sh' \
         'COMMAND bash ''${CMAKE_CURRENT_SOURCE_DIR}/tools/bakeKernel.sh'
+  ''
+  + ''
+    # TODO: below fails to regain parallel execution, it only disables the warning messages about unused -parallel-jobs
+    # can be removed when https://github.com/GPUOpen-LibrariesAndSDKs/HIPRT/issues/21 is resloved
+    substituteInPlace contrib/Orochi/scripts/kernelCompile.py \
+      --replace-fail "-parallel-jobs=15" ""
+    substituteInPlace scripts/bitcodes/precompile_bitcode.py \
+      --replace-fail "-parallel-jobs=15" ""
+
+    substituteInPlace scripts/bitcodes/compile.py \
+      --replace-fail "-parallel-jobs=' + str(parallel_jobs) + '" ""
   '';
 
   nativeBuildInputs = [
