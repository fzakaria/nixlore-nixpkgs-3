From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naja: 0.4.1 -> 0.8.13
Date: Mon, 28 Dec 2026 13:00:02 +0000
Message-ID: <608469.patch.b13b2c7be053@nixpkgs.nixlore.dev>
In-Reply-To: <608469@nixpkgs.nixlore.dev>
References: <608469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608469/commits/b13b2c7be053d5af324148fe050d37f8218babee
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/na/naja/package.nix | 67 +++++++++++++++++++++++---------
 1 file changed, 49 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 08817a437ed0..32a216971728 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -8,22 +8,29 @@
   capnproto,
   doxygen,
   flex,
+  fmt,
   pkg-config,
   python3,
   sphinx,
   onetbb,
+  tomlplusplus,
+  zlib,
+  ghdl,
+  iverilog,
+  verilator,
+  yosys,
   buildPackages,
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "naja";
-  version = "0.4.1";
+  version = "0.8.13";
 
   src = fetchFromGitHub {
     owner = "keplertech";
     repo = "naja";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QKKV1+xhodA66404ez7w+V0gYatsCoAYq3IuvB3QPnA=";
+    hash = "sha256-Y+cjjdhx/cVemjjRvAEjpRL8TrfTCWvjVBAPjZDB3cg=";
     fetchSubmodules = true;
   };
 
@@ -53,13 +60,31 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     patchShebangs --build test/test_utils/diff_files.py
+
+    # Avoid parallel CTest collisions in Nix sandbox where ASLR is disabled and `this` has the same address
+    substituteInPlace test/nl/formats/vhdl/VHDLConstructorTest.cpp \
+      --replace-fail '#include <zlib.h>' '#include <zlib.h>
+#include <unistd.h>' \
+      --replace-fail 'std::to_string(reinterpret_cast<uintptr_t>(this))' '(std::to_string(getpid()) + "-" + std::to_string(reinterpret_cast<uintptr_t>(this)))'
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [
-      "-Wno-character-conversion"
-    ]
-  );
+  env =
+    lib.optionalAttrs stdenv.cc.isClang {
+      NIX_CFLAGS_COMPILE = "-Wno-character-conversion";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      # Disable Darwin failing tests (SIGTRAP)
+      GTEST_FILTER = "-${
+        lib.concatStringsSep ":" [
+          "BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval"
+          "BNETests.normalizeNodeDeletion"
+          "ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions"
+          "LoadlessRemoveLogicTests.simple_2_loadless_2_levels"
+          "LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne"
+          "ReductionOptTests.testTruthTablesMap_bne"
+        ]
+      }";
+    };
 
   strictDeps = true;
 
@@ -75,15 +100,28 @@ stdenv.mkDerivation (finalAttrs: {
     python3 # test scripts
   ];
 
+  nativeCheckInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    ghdl
+    iverilog
+    verilator
+    yosys
+  ];
+
   buildInputs = [
     boost
     capnproto # cmake modules
     flex # include dir
+    fmt
     onetbb
     python3
+    tomlplusplus
+    zlib
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "SLANG_USE_SYSTEM_FMT" true)
+    (lib.cmakeBool "SLANG_USE_SYSTEM_BOOST" true)
+    (lib.cmakeBool "SLANG_USE_SYSTEM_TOMLPLUSPLUS" true)
     # provide correct executables for cross
     (lib.cmakeFeature "Python3_EXECUTABLE" (lib.getExe python3.pythonOnBuildForHost))
     # TODO: remove these once capnp cross is fixed properly
@@ -93,17 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # Disable Darwin failing tests (SIGTRAP)
-  env.GTEST_FILTER = lib.optionalString stdenv.hostPlatform.isDarwin "-${
-    lib.concatStringsSep ":" [
-      "BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval"
-      "BNETests.normalizeNodeDeletion"
-      "ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions"
-      "LoadlessRemoveLogicTests.simple_2_loadless_2_levels"
-      "LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne"
-      "ReductionOptTests.testTruthTablesMap_bne"
-    ]
-  }";
+  preCheck = ''
+    # Python's zipfile rejects mtimes before 1980
+    find ../test -exec touch -d '1980-01-02' {} +
+  '';
 
   passthru.updateScript = nix-update-script { };
 
