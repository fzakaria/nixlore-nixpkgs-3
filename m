From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrow-cpp: add cmakeConfigModules and test
Date: Sun, 27 Dec 2026 11:56:35 +0000
Message-ID: <608021.patch.4ef5616c8c9c@nixpkgs.nixlore.dev>
In-Reply-To: <608021@nixpkgs.nixlore.dev>
References: <608021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608021/commits/4ef5616c8c9c9afebd96885dba6caeee9bee6703
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtest must be in propagatedBuildInputs becaues some CMake files expect it.
---
 pkgs/by-name/ar/arrow-cpp/package.nix | 29 ++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index c8307d497aaf..0312946b42cd 100644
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
@@ -382,7 +398,14 @@ stdenv.mkDerivation (finalAttrs: {
       enableJemalloc
       enableS3
       enableGcs
-      ;
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    ;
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
