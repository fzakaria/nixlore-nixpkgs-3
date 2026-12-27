From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libvpl: clean up packaging and adopt
Date: Sun, 27 Dec 2026 20:55:06 +0000
Message-ID: <608212.patch.6863b495f8a4@nixpkgs.nixlore.dev>
In-Reply-To: <608212@nixpkgs.nixlore.dev>
References: <608212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608212/commits/6863b495f8a46628331df0f07d058a8a9df177b2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../by-name/li/libvpl/opengl-driver-lib.patch | 21 +++-------
 pkgs/by-name/li/libvpl/package.nix            | 41 ++++++++++---------
 2 files changed, 27 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/li/libvpl/opengl-driver-lib.patch b/pkgs/by-name/li/libvpl/opengl-driver-lib.patch
index 5913190a5384..50b15ba46139 100644
--- a/pkgs/by-name/li/libvpl/opengl-driver-lib.patch
+++ b/pkgs/by-name/li/libvpl/opengl-driver-lib.patch
@@ -1,19 +1,8 @@
 --- a/libvpl/src/mfx_dispatcher_vpl_loader.cpp
 +++ b/libvpl/src/mfx_dispatcher_vpl_loader.cpp
-@@ -548,6 +548,16 @@ mfxStatus LoaderCtxVPL::BuildListOfCandidateLibs() {
-         it++;
-     }
-
-+    // fourth priority
-+    searchDirList.clear();
-+    searchDirList.push_back("@driverLink@/lib");
-+    it = searchDirList.begin();
-+    while (it != searchDirList.end()) {
-+        STRING_TYPE nextDir = (*it);
-+        sts                 = SearchDirForLibs(nextDir, m_libInfoList, LIB_PRIORITY_05);
-+        it++;
-+    }
-+
-     // lowest priority: legacy MSDK installation
+@@ -578,4 +578,5 @@
      searchDirList.clear();
-     GetSearchPathsLegacy(searchDirList);
+     ParseEnvSearchPaths("ONEVPL_SEARCH_PATH", searchDirList);
++    searchDirList.push_back("@driverLink@/lib");
+     it = searchDirList.begin();
+     while (it != searchDirList.end()) {
diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
index 6079ef960ba3..52db403e8980 100644
--- a/pkgs/by-name/li/libvpl/package.nix
+++ b/pkgs/by-name/li/libvpl/package.nix
@@ -1,12 +1,12 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
-  cmake,
-  pkg-config,
   replaceVars,
   addDriverRunpath,
   bashNonInteractive,
+  cmake,
+  pkgConfigCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,38 +16,41 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "intel";
     repo = "libvpl";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0e8kwiq+Sc9RZBJ+D1eVm7X9v8k46EuCiyjPvEa2dfQ=";
   };
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
+  patches = [
+    (replaceVars ./opengl-driver-lib.patch {
+      inherit (addDriverRunpath) driverLink;
+    })
   ];
 
-  buildInputs = [
-    bashNonInteractive
-  ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ bashNonInteractive ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  patches = [
-    (replaceVars ./opengl-driver-lib.patch {
-      inherit (addDriverRunpath) driverLink;
-    })
-  ];
-
   doCheck = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "vpl" ];
+  # vpl.pc reports the API version without the patch number.
+  dontPkgConfigCheckVersion = true;
+
   meta = {
     description = "Intel Video Processing Library";
     homepage = "https://intel.github.io/libvpl/";
+    changelog = "https://github.com/intel/libvpl/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.linux;
+    inherit (finalAttrs) pkgConfigModules;
   };
 })
