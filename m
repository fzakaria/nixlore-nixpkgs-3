From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvino: 2026.4.0 -> 2026.5.1
Date: Sat, 19 Dec 2026 09:47:48 +0000
Message-ID: <604585.patch.465a80615420@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585/commits/465a806154206746b00867321c88c0eca820b5d7
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219094748.wImV24ZPTLACUxDFaAk8hIwZTufCZt6pT9V8t9pJ_Ko@z>

Assisted-by: DeepSeek Harness (Muse-Glimmer-1.5-30B-Q4_K-vision)
---
 pkgs/by-name/op/openvino-genai/package.nix    | 19 ++++++++++---------
 .../op/openvino-tokenizers/package.nix        | 19 ++++++++++---------
 ...m-pcre2-and-sentencepiece-binary-dir.patch |  8 ++++----
 pkgs/by-name/op/openvino/package.nix          |  4 ++--
 4 files changed, 26 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index 7669ef155580..08d089059100 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -17,6 +17,9 @@
   python3Packages,
 }:
 
+# nixpkgs-update: no auto update
+# version needs to stay in sync with openvino
+
 let
   inherit (lib) cmakeBool cmakeFeature;
 
@@ -55,18 +58,16 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-genai";
-  version = "2026.4.0.0";
+  version = "2026.5.1.0";
 
   __structuredAttrs = true;
 
-  src =
-    assert lib.hasPrefix openvino.version finalAttrs.version;
-    fetchFromGitHub {
-      owner = "openvinotoolkit";
-      repo = "openvino.genai";
-      tag = finalAttrs.version;
-      hash = "sha256-sRJbnXF7/CaHx86+dbIDv9FC1GthMW58vstQ4elf16Q=";
-    };
+  src = fetchFromGitHub {
+    owner = "openvinotoolkit";
+    repo = "openvino.genai";
+    tag = finalAttrs.version;
+    hash = "sha256-OrACHMoE9Fos2S7tgvUaryNJxa9dlKSZLZhHr+XLo9Y=";
+  };
 
   outputs = [
     "out"
diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
index 9d5eca73ff96..4cb6da358979 100644
--- a/pkgs/by-name/op/openvino-tokenizers/package.nix
+++ b/pkgs/by-name/op/openvino-tokenizers/package.nix
@@ -11,24 +11,25 @@
   sentencepiece,
 }:
 
+# nixpkgs-update: no auto update
+# version needs to stay in sync with openvino
+
 let
   inherit (lib) cmakeBool cmakeFeature;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-tokenizers";
-  version = "2026.4.0.0";
+  version = "2026.5.1.0";
 
   __structuredAttrs = true;
 
-  src =
-    assert lib.hasPrefix openvino.version finalAttrs.version;
-    fetchFromGitHub {
-      owner = "openvinotoolkit";
-      repo = "openvino_tokenizers";
-      tag = finalAttrs.version;
-      hash = "sha256-M+HPqxwCZCBxSmpcnaIPBtEniRD9H1lCFgOrqH/eAFQ=";
-    };
+  src = fetchFromGitHub {
+    owner = "openvinotoolkit";
+    repo = "openvino_tokenizers";
+    tag = finalAttrs.version;
+    hash = "sha256-urOHqlsjqCp4enmKC8COaNh9rkhU6MnFuml32E243bQ=";
+  };
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
index f72cc0c94c09..711a7dcefd08 100644
--- a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
+++ b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
@@ -10,14 +10,14 @@ index ec9bbc77..02a30719 100644
          )
      else()
        target_include_directories(${TARGET_NAME} SYSTEM PRIVATE
-@@ -182,28 +183,9 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
+@@ -182,28 +183,10 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
  endfunction()
  
  function(ov_tokenizers_link_pcre2 TARGET_NAME)
 -  FetchContent_Declare(
 -      pcre2
--      URL https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.46/pcre2-10.46.zip
--      URL_HASH SHA256=d872153b2d2338f7bc7b6e9bcc2f7f0c8a529c34fe48c538fea0b3a4e062f046
+-      URL https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.48/pcre2-10.48.zip
+-      URL_HASH SHA256=fdd9ecbf74348e0f1906365dcd922745b6675115b20b3a8cdd0e6c83a6db2da0
 -  )
 -  FetchContent_GetProperties(pcre2)
 -  if(NOT pcre2_POPULATED)
@@ -34,7 +34,7 @@ index ec9bbc77..02a30719 100644
 -    add_subdirectory(${pcre2_SOURCE_DIR} ${pcre2_BINARY_DIR} EXCLUDE_FROM_ALL)
 -  endif()
 -
--  target_include_directories(${TARGET_NAME} SYSTEM PRIVATE ${pcre2_BINARY_DIR})
+   target_include_directories(${TARGET_NAME} SYSTEM PRIVATE ${pcre2_BINARY_DIR})
 -  target_link_libraries(${TARGET_NAME} PRIVATE pcre2-8)
 +  find_package(PkgConfig REQUIRED)
 +  pkg_check_modules(PCRE2_8 REQUIRED IMPORTED_TARGET libpcre2-8)
diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index ac8ec9a4b6c5..a800ff40cf56 100644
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
