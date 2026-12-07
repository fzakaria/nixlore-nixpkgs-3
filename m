From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/67] rocmPackages_10.rdc: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:13 +0000
Message-ID: <598757.patch.7568069383eb@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/7568069383ebae8b4b9148fe5debc8ad1ba66b91
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130513.ReE17nE0TorxYjqxtZ5Cdqwi5YTsxodszBV6akbHUC8@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  3 ++-
 .../10/rdc/0001-fix-cpp-imports.patch         | 26 +++++++++++++++++++
 .../rocm-modules/10/rdc/default.nix           | 19 +++++++++++---
 3 files changed, 43 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rdc/0001-fix-cpp-imports.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 69e30357cdfc..bac69c6b9d08 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -80,7 +80,8 @@ let
 
       aqlprofile = self.callPackage ./aqlprofile { };
 
-      #rdc = self.callPackage ./rdc { };
+      # TODO: init ROCmValidationSuite
+      rdc = self.callPackage ./rdc { };
 
       #rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { };
 
diff --git a/pkgs/development/rocm-modules/10/rdc/0001-fix-cpp-imports.patch b/pkgs/development/rocm-modules/10/rdc/0001-fix-cpp-imports.patch
new file mode 100644
index 000000000000..3915afba10ba
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rdc/0001-fix-cpp-imports.patch
@@ -0,0 +1,26 @@
+From f51da9a40ddcdd0d3c2595e44e53f3a13517e96c Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Tue, 1 Dec 2026 11:50:18 +1100
+Subject: [PATCH] fix cpp imports
+
+---
+ tests/rdc_tests/test_base.cc | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/tests/rdc_tests/test_base.cc b/tests/rdc_tests/test_base.cc
+index cfa34f56b28..f9e4485cc52 100644
+--- a/tests/rdc_tests/test_base.cc
++++ b/tests/rdc_tests/test_base.cc
+@@ -27,6 +27,9 @@ THE SOFTWARE.
+ #include "amd_smi/amdsmi.h"
+ #include "rdc_tests/test_common.h"
+ 
++#include <iomanip>
++#include <iostream>
++
+ static const int kOutputLineLength = 80;
+ static const char kLabelDelimiter[] = "####";
+ static const char kDescriptionLabel[] = "TEST DESCRIPTION";
+-- 
+2.56.1
+
diff --git a/pkgs/development/rocm-modules/10/rdc/default.nix b/pkgs/development/rocm-modules/10/rdc/default.nix
index 6825df228c58..7079e90e1eea 100644
--- a/pkgs/development/rocm-modules/10/rdc/default.nix
+++ b/pkgs/development/rocm-modules/10/rdc/default.nix
@@ -19,6 +19,8 @@
   gtest,
   buildDocs ? true,
   buildTests ? false,
+  # for tests
+  rdc
 }:
 
 let
@@ -49,7 +51,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdc";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -59,17 +61,18 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals buildTests [
     "test"
+    "examples"
   ];
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rdc"
       "shared"
     ];
-    hash = "sha256-SmySauRxFnEQJVTjGYf4TpmQclTwZG2RZrk3u6ko5Qo=";
+    hash = "sha256-k6frKHntRIBitM9KK5SJjk0k/+FSHH/846d615w9LB4=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rdc";
 
@@ -78,6 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-cmake-cxxflags.patch
     # https://github.com/ROCm/rocm-systems/pull/2424
     ./fix-libcap-pkgconfig.patch
+  ]
+  ++ lib.optionals buildTests [
+    ./0001-fix-cpp-imports.patch
   ];
 
   nativeBuildInputs = [
@@ -122,6 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals buildTests [
     "-DBUILD_TESTS=ON"
+    "-DBUILD_SHARED_LIBS=OFF"
+    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
   ];
 
   postPatch = ''
@@ -135,10 +143,13 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString buildTests ''
     mkdir -p $test
-    mv $out/bin/rdctst_tests $test/bin
+    mv $out/share/rdc/rdctst_tests $test/bin
+    mkdir -p $examples
+    mv $out/share/rdc/example $examples/bin
   '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rdcTested = rdc.override{ buildTests = true; };
 
   meta = {
     description = "Simplifies administration and addresses infrastructure challenges in cluster and datacenter environments";
