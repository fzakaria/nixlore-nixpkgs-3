From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvino-tokenizers: 2026.4.0.0 -> 2026.5.1.0
Date: Tue, 17 Nov 2026 05:02:34 +0000
Message-ID: <589326.patch.b6aeab9c83a6@nixpkgs.nixlore.dev>
In-Reply-To: <589326@nixpkgs.nixlore.dev>
References: <589326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589326/commits/b6aeab9c83a6f9f25d04f8cc97a0a44bf6140a46
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvinotoolkit/openvino_tokenizers/compare/2026.4.0.0...2026.5.1.0

Changelog: https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/2026.5.1.0
---
 pkgs/by-name/op/openvino-tokenizers/package.nix        |  4 ++--
 ...use-system-pcre2-and-sentencepiece-binary-dir.patch | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
index 9d5eca73ff96..0f98b46fd160 100644
--- a/pkgs/by-name/op/openvino-tokenizers/package.nix
+++ b/pkgs/by-name/op/openvino-tokenizers/package.nix
@@ -17,7 +17,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-tokenizers";
-  version = "2026.4.0.0";
+  version = "2026.5.1.0";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino_tokenizers";
       tag = finalAttrs.version;
-      hash = "sha256-M+HPqxwCZCBxSmpcnaIPBtEniRD9H1lCFgOrqH/eAFQ=";
+      hash = "sha256-urOHqlsjqCp4enmKC8COaNh9rkhU6MnFuml32E243bQ=";
     };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
index f72cc0c94c09..fecff16f8ec7 100644
--- a/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
+++ b/pkgs/by-name/op/openvino-tokenizers/use-system-pcre2-and-sentencepiece-binary-dir.patch
@@ -1,8 +1,8 @@
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index ec9bbc77..02a30719 100644
+index 1eae63c9..4abcaef0 100644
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
