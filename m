From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-npu-driver: 1.38.0 -> 1.39.1
Date: Sat, 19 Dec 2026 13:01:00 +0000
Message-ID: <604644.patch.8925b45efe67@nixpkgs.nixlore.dev>
In-Reply-To: <604644@nixpkgs.nixlore.dev>
References: <604644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604644/commits/8925b45efe67778ea250d449688973edb6c41ea3
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219130100.u4VhEiJEv2j1WDh-FteNFuAvlU0Trw90td1cSu2Y4W4@z>

https://github.com/intel/linux-npu-driver/releases/tag/v1.39.1

Assisted-by: DeepSeek Harness (claude-fable-5-2)
---
 pkgs/by-name/in/intel-npu-driver/package.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index 405f732d8096..0a7a0935d6a2 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-npu-driver";
-  version = "1.38.0";
+  version = "1.39.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "linux-npu-driver";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-YuxthJBkCY0t/fdJgq5m+z0F4wuLzYLKrJpui99J3ZM=";
+    hash = "sha256-VbGBQAFN7pjeyyYZdSidqGOWixbggfteYLuZx6UNVc4=";
   };
 
   buildInputs = [
@@ -36,8 +36,6 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=missing-field-initializers";
-
   outputs = [
     "out"
     "validation"
@@ -45,8 +43,6 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    rm third_party/cmake/level-zero.cmake
-
     # Load the compiler from its store path instead of next to the driver.
     substituteInPlace umd/level_zero_driver/source/ext/vcl_symbols.hpp \
       --replace-fail 'getDriverLibDir() /' \
@@ -56,14 +52,6 @@ stdenv.mkDerivation rec {
       "cmake_minimum_required" \
       "# cmake_minimum_required"
 
-    substituteInPlace third_party/CMakeLists.txt --replace-fail \
-      "include(cmake/level-zero.cmake)" \
-      "include(cmake/FindLevelZero.cmake)"
-
-    substituteInPlace third_party/level-zero-npu-extensions/ze_graph_ext.h --replace-fail \
-    "#include \"ze_api.h\"" \
-    "#include <level_zero/ze_api.h>"
-
     substituteInPlace validation/{kmd-test,umd-test}/CMakeLists.txt --replace-fail \
       "COMPONENT validation-npu" \
       "DESTINATION $validation/bin COMPONENT validation-npu"
