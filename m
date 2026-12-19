From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openvino: 2026.4.0 -> 2026.5.1
Date: Sat, 19 Dec 2026 09:47:48 +0000
Message-ID: <604585.patch.8813c00199b9@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585/commits/8813c00199b960c9aed08b48f70f0845ce16932a
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino/releases/tag/2026.5.1

Assisted-by: DeepSeek Harness (Muse-Glimmer-1.5-30B-Q4_K-vision, claude-fable-5-2)
---
 pkgs/by-name/op/openvino/gcc-16-fix.patch | 17 -----------------
 pkgs/by-name/op/openvino/package.nix      |  8 ++------
 2 files changed, 2 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/op/openvino/gcc-16-fix.patch

diff --git a/pkgs/by-name/op/openvino/gcc-16-fix.patch b/pkgs/by-name/op/openvino/gcc-16-fix.patch
deleted file mode 100644
index 26d3183ea093..000000000000
--- a/pkgs/by-name/op/openvino/gcc-16-fix.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/cmake/developer_package/compile_flags/functions.cmake b/cmake/developer_package/compile_flags/functions.cmake
-index baff79893fe0..a2ca8fa764c1 100644
---- a/cmake/developer_package/compile_flags/functions.cmake
-+++ b/cmake/developer_package/compile_flags/functions.cmake
-@@ -290,7 +290,11 @@ macro(ov_arm_sve_optimization_flags flags)
-                 # (svld1/svmla_f32/...) and are unaffected. Both GCC and Clang auto-vectorize to SVE here,
-                 # but the knob is compiler-specific (Android/MSVC/IntelLLVM handled above).
-                 if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
--                    list(APPEND ${flags} --param=aarch64-autovec-preference=1)
-+                    if(CMAKE_CXX_COMPILER_VERSION VERSION_GREATER_EQUAL 16)
-+                        list(APPEND ${flags} --param=aarch64-autovec-preference=asimd-only)
-+                    else()
-+                        list(APPEND ${flags} --param=aarch64-autovec-preference=1)
-+                    endif()
-                 elseif(CMAKE_CXX_COMPILER_ID MATCHES "^(Clang|AppleClang)$")
-                     list(APPEND ${flags} -mllvm -scalable-vectorization=off)
-                 endif()
diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index ac8ec9a4b6c5..7bb2d33e410c 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -55,14 +55,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino";
-  version = "2026.4.0";
+  version = "2026.5.1";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
     repo = "openvino";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-WIFbm2/lptoJGBVqpYM/qD9MHOTpayMT95fXOLmlfP4=";
+    hash = "sha256-NF36trlLQcF5+o/snzmdqduzPyN5L7BH94d9+GAyzPg=";
   };
 
   outputs = [
@@ -91,10 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://aur.archlinux.org/cgit/aur.git/tree/010-openvino-change-install-paths.patch?h=openvino
     ./cmake-install-paths.patch
-
-    # Fix aarch64 build on GCC 16
-    # Upstream PR: https://github.com/openvinotoolkit/openvino/pull/38268/changes
-    ./gcc-16-fix.patch
   ];
 
   cmakeFlags = [
