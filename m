From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.164.0 -> 1.166.1
Date: Thu, 31 Dec 2026 21:55:37 +0000
Message-ID: <609969.patch.22fe821c33ae@nixpkgs.nixlore.dev>
In-Reply-To: <609969@nixpkgs.nixlore.dev>
References: <609969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609969/commits/22fe821c33aea54c49a2113cff1b9b15893c84a1
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://github.com/llvm/circt/releases/tag/firtool-1.166.1

The LLVM derivation was modified to include libiconv flags on darwin
since it is required to build llvm-strings.
See:
https://github.com/llvm/llvm-project/commit/98a69abb8afaddfdb143d3da533df52331e3c264
https://github.com/llvm/llvm-project/commit/33e04134cf85f9988c1450c135b99696fa8ed4fe

Assisted-By: pi (gpt-6.2-sol)
---
 pkgs/by-name/ci/circt/circt-llvm.nix | 5 +++++
 pkgs/by-name/ci/circt/package.nix    | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/circt-llvm.nix b/pkgs/by-name/ci/circt/circt-llvm.nix
index 48b2a38c0262..2656880b097e 100644
--- a/pkgs/by-name/ci/circt/circt-llvm.nix
+++ b/pkgs/by-name/ci/circt/circt-llvm.nix
@@ -6,6 +6,7 @@
   circt,
   llvm,
   python3,
+  libiconv,
   zstd,
 }:
 stdenv.mkDerivation {
@@ -43,6 +44,10 @@ stdenv.mkDerivation {
     (lib.cmakeBool "LLVM_INSTALL_GTEST" true)
     (lib.cmakeBool "LLVM_OPTIMIZED_TABLEGEN" true)
     (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "host")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "Xcode_Iconv_HEADER" "${lib.getDev libiconv}/include/iconv.h")
+    (lib.cmakeFeature "Xcode_Iconv_LIBRARY" "${lib.getLib libiconv}/lib/libiconv.dylib")
   ];
 
   outputs = [
diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index d0af75389c01..8323a3cacf0e 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -26,12 +26,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "circt";
-  version = "1.164.0";
+  version = "1.166.1";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     tag = "firtool-${finalAttrs.version}";
-    hash = "sha256-ns526rwgRbQBAaYZfFauCa+WCwjoDILK31/eeu+BddY=";
+    hash = "sha256-YqI+jvI8hGy8fzx+763aqKU55uosSFuq3L3E1dasAD4=";
     fetchSubmodules = true;
   };
 
