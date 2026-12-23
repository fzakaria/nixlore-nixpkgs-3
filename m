From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "blood: add aarch64-darwin support"
Date: Wed, 23 Dec 2026 12:00:00 +0000
Message-ID: <606380.patch.67c85c748c2e@nixpkgs.nixlore.dev>
In-Reply-To: <606380@nixpkgs.nixlore.dev>
References: <606380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606380/commits/67c85c748c2e5cacd7d83043fc65e2a9bac778da
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 23bdfe7803928ce60482967a6da157bf44a1bc03.
---
 pkgs/by-name/bl/blood/package.nix | 27 ++-------------------------
 pkgs/by-name/bl/blood/update.sh   |  1 -
 2 files changed, 2 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
index bc7a6553d035..72c86ae37b3c 100644
--- a/pkgs/by-name/bl/blood/package.nix
+++ b/pkgs/by-name/bl/blood/package.nix
@@ -7,8 +7,6 @@
   patchelf,
   llvmPackages,
   versionCheckHook,
-  apple-sdk_15,
-  darwinMinVersionHook,
 }:
 
 let
@@ -27,11 +25,6 @@ let
       cpu = "generic";
       hash = "sha256-JI0XnE1CwjigWrhQi13iye4yeCKQUyJ06AVjk+RtHpA=";
     };
-    aarch64-darwin = {
-      host = "macos-arm64";
-      cpu = "apple-m1";
-      hash = "sha256-fLtV2uWdciTi0fscaiBKTTYBBcJY96ig5GNjfO2SISg=";
-    };
   };
 
   seedInfo =
@@ -50,17 +43,6 @@ let
     llvmPackages.lld
   ];
 
-  # Blood targets macOS 15.0 minimum
-  darwinWrapperFlags = lib.optionalString stdenv.hostPlatform.isDarwin (
-    lib.concatMapAttrsStringSep "" (name: value: " --set ${name} ${value}") {
-      DEVELOPER_DIR = apple-sdk_15;
-      "DEVELOPER_DIR_${llvmPackages.clang.suffixSalt}" = apple-sdk_15;
-      SDKROOT = apple-sdk_15.sdkroot;
-      MACOSX_DEPLOYMENT_TARGET = "15.0";
-      "MACOSX_DEPLOYMENT_TARGET_${llvmPackages.clang.suffixSalt}" = "15.0";
-    }
-  );
-
   optionalLinux = lib.optionalString stdenv.hostPlatform.isLinux;
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -86,11 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.lld
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-    (darwinMinVersionHook "15.0")
-  ];
-
   dontConfigure = true;
 
   # `blood` hashes its own executable, and std-store is sealed against
@@ -150,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     for prog in blood blood-dev; do
       makeWrapper $out/lib/blood/$prog $out/bin/$prog \
         --set-default BLOOD_CC ${lib.getExe llvmPackages.clang} \
-        --suffix PATH : ${toolchainPath}${darwinWrapperFlags}
+        --suffix PATH : ${toolchainPath}
     done
 
     runHook postInstall
@@ -170,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       Blood is a pre-alpha systems programming language that compiles to
       native code and WebAssembly. On x86-64 Linux it needs an Intel Haswell
-      or AMD Zen CPU or newer (x86-64-v3). On ARM Darwin `aarch64-darwin`, MacOS 15.0 or newer.
+      or AMD Zen CPU or newer (x86-64-v3).
     '';
     homepage = "https://github.com/anomalyco/blood";
     changelog = "https://github.com/anomalyco/blood/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/bl/blood/update.sh b/pkgs/by-name/bl/blood/update.sh
index 4b4bdc38cbf7..63340c0179ac 100755
--- a/pkgs/by-name/bl/blood/update.sh
+++ b/pkgs/by-name/bl/blood/update.sh
@@ -26,7 +26,6 @@ sums=$(curl -fsSL "https://github.com/anomalyco/blood/releases/download/$latestT
 declare -A hosts=(
   [x86_64-linux]=linux-x86_64
   [aarch64-linux]=linux-arm64
-  [aarch64-darwin]=macos-arm64
 )
 
 for system in "${!hosts[@]}"; do
