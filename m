From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arrow-cpp: add cmakeConfigModules and test
Date: Sun, 27 Dec 2026 11:56:35 +0000
Message-ID: <608021.patch.eb5fd48ab5f6@nixpkgs.nixlore.dev>
In-Reply-To: <608021@nixpkgs.nixlore.dev>
References: <608021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608021/commits/eb5fd48ab5f6c906cd857be4e36649e76024cd97
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227115635.PZ8-KEzX_8rOUtGHlMl8aEJE_NCMdrIe9ghKaO8xTj8@z>

gtest must be in propagatedBuildInputs becaues some CMake files expect it.
---
 pkgs/by-name/ar/arrow-cpp/package.nix | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index c8307d497aaf..b78bd907488f 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -194,7 +194,6 @@ stdenv.mkDerivation (finalAttrs: {
     flatbuffers
     gflags
     glog
-    gtest
     libbacktrace
     lz4
     nlohmann_json # alternative JSON parser to rapidjson
@@ -229,6 +228,10 @@ stdenv.mkDerivation (finalAttrs: {
     azure-sdk-for-cpp.storage-files-datalake
   ];
 
+  propagatedBuildInputs = [
+    gtest
+  ];
+
   strictDeps = true;
 
   # fails tests on glibc with this enabled
@@ -375,6 +378,19 @@ stdenv.mkDerivation (finalAttrs: {
       "arrow-testing"
       "parquet"
     ];
+    cmakeConfigModules = [
+      "Arrow"
+      "arrow"
+      "ArrowAcero"
+      "ArrowCompute"
+      "ArrowDataset"
+      "ArrowFlight"
+      "ArrowFlightSql"
+      "ArrowFlightTesting"
+      "ArrowSubstrait"
+      "ArrowTesting"
+      "Parquet"
+    ];
   };
   passthru = {
     inherit
@@ -383,6 +399,13 @@ stdenv.mkDerivation (finalAttrs: {
       enableS3
       enableGcs
       ;
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 })
