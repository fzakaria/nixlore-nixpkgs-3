From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openvino-tokenizers: 2026.4.0.0 -> 2026.5.1.0
Date: Sat, 19 Dec 2026 09:47:50 +0000
Message-ID: <604585.patch.3f4ac1b67610@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585/commits/3f4ac1b67610955fb84802633098e0562492da50
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (Muse-Glimmer-1.5-30B-Q4_K-vision, claude-fable-5-2)
---
 .../op/openvino-tokenizers/package.nix        | 19 ++++++++++---------
 ...m-pcre2-and-sentencepiece-binary-dir.patch |  8 ++++----
 2 files changed, 14 insertions(+), 13 deletions(-)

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
index f72cc0c94c09..92bc03e6d266 100644
--- a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
+++ b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
@@ -2,7 +2,7 @@ diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
 index ec9bbc77..02a30719 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -158,6 +158,7 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
+@@ -161,6 +161,7 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
          "${_sp_src}/third_party/protobuf-lite" # for "google/protobuf/port_def.inc"
          "${_sp_src}/third_party/" # for "absl/strings/string_view.h" and "darts_clone/darts.h"
          "${_sp_src}" # for "third_party/absl/strings/string_view.h"
@@ -10,14 +10,14 @@ index ec9bbc77..02a30719 100644
          )
      else()
        target_include_directories(${TARGET_NAME} SYSTEM PRIVATE
-@@ -182,28 +183,9 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
+@@ -185,28 +186,9 @@ function(ov_tokenizers_link_sentencepiece TARGET_NAME)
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
