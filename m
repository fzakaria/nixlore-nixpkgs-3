From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] octomap: 1.10.1 -> 2.0.1
Date: Fri, 27 Nov 2026 20:22:26 +0000
Message-ID: <594333.patch.51ec2bb1d6e7@nixpkgs.nixlore.dev>
In-Reply-To: <594333@nixpkgs.nixlore.dev>
References: <594333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594333/commits/51ec2bb1d6e7822d9fa74fe6ad4a39ee0ba899f6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127202226.OTQ0NmaHBJ9lMQJbHhljvRE7Rh6K7DedQoM57K7JpHs@z>

Diff: https://github.com/OctoMap/octomap/compare/v1.10.1...v2.0.1

Changelog: https://github.com/OctoMap/octomap/releases/tag/v2.0.1
---
 pkgs/by-name/oc/octomap/package.nix | 53 +++++++++++++++++++----------
 1 file changed, 35 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/oc/octomap/package.nix b/pkgs/by-name/oc/octomap/package.nix
index 559cfd7eacd1..2bc87c4e1f7f 100644
--- a/pkgs/by-name/oc/octomap/package.nix
+++ b/pkgs/by-name/oc/octomap/package.nix
@@ -2,40 +2,55 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
+  llvmPackages,
+  nix-update-script,
+  testers,
+  enableOpenmp ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "octomap";
-  version = "1.10.1";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "OctoMap";
     repo = "octomap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GlYfAZGSMO8nMQxFyvFs+ZM8vBRMlnpfiIXe6kCUJa0=";
+    hash = "sha256-oCBvmYbFZ9aSn/3ljItccrrvaBHngshvn2HTLTzN8kg=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+
   sourceRoot = "${finalAttrs.src.name}/octomap";
 
-  patches = [
-    (fetchpatch2 {
-      name = "prepare-for-next-patch.patch";
-      url = "https://github.com/OctoMap/octomap/commit/c5c714139a82969915b84cd5548dedcd257ebf1e.patch?full_index=1";
-      stripLen = 1;
-      excludes = [ ".gitignore" ];
-      hash = "sha256-p/qvBiqeZt93aI7p7MYG6SUwcRlchHV9AnXKVTzBhRs=";
-    })
-    (fetchpatch2 {
-      name = "fix-gcc16.patch";
-      url = "https://github.com/OctoMap/octomap/commit/d7e54ca1c4074f88381c07bfdd685bd4fced0636.patch?full_index=1";
-      stripLen = 1;
-      hash = "sha256-8ZwX1CJFykMduEEXIqTRH9VHn7ItvO/ZfdNNDIDmtss=";
-    })
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = lib.optional (enableOpenmp && stdenv.cc.isClang) llvmPackages.openmp;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "OCTOMAP_USE_OPENMP" enableOpenmp)
   ];
 
-  nativeBuildInputs = [ cmake ];
+  doCheck = true;
+
+  passthru = {
+    inherit enableOpenmp;
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -50,5 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       nim65s
     ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    cmakeConfigModules = [ "octomap" ];
+    pkgConfigModules = [ "octomap" ];
   };
 })
