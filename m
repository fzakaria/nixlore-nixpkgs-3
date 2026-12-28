From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0.4.1 -> 0.8.15
Date: Mon, 28 Dec 2026 14:03:18 +0000
Message-ID: <608469.c8152798621@nixpkgs.nixlore.dev>
In-Reply-To: <608469@nixpkgs.nixlore.dev>
References: <608469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608469#issuecomment-8152798621
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228140318.llc9FhEPw4RmZVH0i8TDaST54SntEk5DNBXtjOyUQaw@z>

## :white_check_mark: `npb` result for [#608469](https://github.com/NixOS/nixpkgs/pull/608469)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52305246934/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 72ef2499f76a9efd92c3d535c731ba0dc40100b9 → 72ef2499f76a9efd92c3d535c731ba0dc40100b9\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 72ef2499f76a9efd92c3d535c731ba0dc40100b9 --head 72ef2499f76a9efd92c3d535c731ba0dc40100b9 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 08817a437ed0ed8c86d97a95df9046346c63e757..f38cd5cd5e566f9fcf8622cd9d711ab22b4d2c17 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -2,28 +2,48 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
   bison,
   boost,
+  buildPackages,
   capnproto,
+  cmake,
   doxygen,
   flex,
+  fmt,
+  ghdl,
+  iverilog,
+  nix-update-script,
+  onetbb,
   pkg-config,
   python3,
   sphinx,
-  onetbb,
-  buildPackages,
-  nix-update-script,
+  tomlplusplus,
+  verilator,
+  yosys,
+  zlib,
 }:
+
+let
+  canExecuteTests = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  darwinDisabledTests = [
+    "BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval"
+    "BNETests.normalizeNodeDeletion"
+    "ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions"
+    "LoadlessRemoveLogicTests.simple_2_loadless_2_levels"
+    "LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne"
+    "ReductionOptTests.testTruthTablesMap_bne"
+  ];
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "naja";
-  version = "0.4.1";
+  version = "0.8.14";
 
   src = fetchFromGitHub {
     owner = "keplertech";
     repo = "naja";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QKKV1+xhodA66404ez7w+V0gYatsCoAYq3IuvB3QPnA=";
+    hash = "sha256-3GzZKchsirKvFewEsEj5jdx2i1jNV7YvIv0xiZXZVGg=";
     fetchSubmodules = true;
   };
 
@@ -34,33 +54,47 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # This is a find module, not a config module, so this doesn't make it get automatically picked up by CMake hooks,
-    # but it's better than dumping it at $out/cmake, and this makes it get moved to dev output
+    # This is a find module, not a config module, so this doesn't make it get
+    # automatically picked up by CMake hooks, but it's better than dumping it
+    # at $out/cmake, and this makes it get moved to dev output
     substituteInPlace cmake/CMakeLists.txt \
       --replace-fail 'DESTINATION cmake' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake'
 
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 3.21)" \
-      "cmake_minimum_required(VERSION 4.0)"
-  ''
-  # disable building tests for cross build
-  + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail 'enable_testing()' "" \
-      --replace-fail 'add_subdirectory(test)' ""
-    substituteInPlace thirdparty/yosys-liberty/CMakeLists.txt \
-      --replace-fail 'add_subdirectory(test)' ""
+      --replace-fail "cmake_minimum_required(VERSION 3.21)" "cmake_minimum_required(VERSION 4.0)"
   ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    patchShebangs --build test/test_utils/diff_files.py
-  '';
+  + (
+    if canExecuteTests then
+      ''
+        patchShebangs --build test/test_utils/diff_files.py
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [
-      "-Wno-character-conversion"
-    ]
+        # Avoid parallel CTest collisions in Nix sandbox where ASLR is disabled and `this` has the same address
+        substituteInPlace test/nl/formats/vhdl/VHDLConstructorTest.cpp \
+          --replace-fail '#include <zlib.h>' $'#include <zlib.h>\n#include <unistd.h>' \
+          --replace-fail \
+            'std::to_string(reinterpret_cast<uintptr_t>(this))' \
+            '(std::to_string(getpid()) + "-" + std::to_string(reinterpret_cast<uintptr_t>(this)))'
+      ''
+    # disable building tests for cross build
+    else
+      ''
+        substituteInPlace CMakeLists.txt \
+          --replace-fail 'enable_testing()' "" \
+          --replace-fail 'add_subdirectory(test)' ""
+        substituteInPlace thirdparty/yosys-liberty/CMakeLists.txt \
+          --replace-fail 'add_subdirectory(test)' ""
+      ''
   );
 
+  env =
+    lib.optionalAttrs stdenv.cc.isClang {
+      NIX_CFLAGS_COMPILE = "-Wno-character-conversion";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      # Disable Darwin failing tests (SIGTRAP)
+      GTEST_FILTER = "-${lib.concatStringsSep ":" darwinDisabledTests}";
+    };
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -71,19 +105,32 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     sphinx
   ]
-  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+  ++ lib.optionals canExecuteTests [
     python3 # test scripts
   ];
 
+  nativeCheckInputs = lib.optionals canExecuteTests [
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
@@ -93,17 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
 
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
 
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 1 package
- `naja`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `naja`
