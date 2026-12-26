From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sable-next-wasm: init from sable-next-unwrapped
Date: Sat, 26 Dec 2026 17:56:56 +0000
Message-ID: <607711.patch.682730764545@nixpkgs.nixlore.dev>
In-Reply-To: <607711@nixpkgs.nixlore.dev>
References: <607711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607711/commits/682730764545cb547836124202574696a3bc0923
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sa/sable-next-unwrapped/package.nix       | 48 ++++++-------
 pkgs/by-name/sa/sable-next-wasm/package.nix   | 70 +++++++++++++++++++
 2 files changed, 93 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/sa/sable-next-wasm/package.nix

diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
index 152518004c71..9abda16ba3c4 100644
--- a/pkgs/by-name/sa/sable-next-unwrapped/package.nix
+++ b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
@@ -4,26 +4,24 @@
   fetchFromForgejo,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpmBuildHook,
   pnpm_12,
-  nodejs-slim,
+  nodejs-slim_26,
   rustPlatform,
-  cargo,
-  rustc,
-  binaryen,
-  lld,
-  wasm-bindgen-cli_0_2_130,
-  llvmPackages,
   nix-update-script,
+  sable-next-wasm,
 }:
 
+let
+  pnpm = pnpm_12;
+  nodejs = nodejs-slim_26;
+in
 stdenv.mkDerivation (finalAttrs: {
-  __structuredAttrs = true;
-  strictDeps = true;
-
   pname = "sable-next-unwrapped";
   version = "26.12.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromForgejo {
     domain = "git.sable.moe";
     owner = "SableClient";
@@ -34,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_12;
+    inherit pnpm;
     fetcherVersion = 5;
     hash = "sha256-j901BNA/CR0BGdYZ6P4RaURLhBPir/lC8Y9aNY0PGhU=";
   };
@@ -45,29 +43,29 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    binaryen
-    # links the wasm module
-    lld
-    nodejs-slim
-    pnpm_12
+    pnpm
     pnpmConfigHook
-    pnpmBuildHook
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-    wasm-bindgen-cli_0_2_130
+    nodejs
   ];
 
   env = {
-    # we need an unwrapped clang/llvm-ar to build for target wasm32
-    CC_wasm32_unknown_unknown = lib.getExe llvmPackages.clang-unwrapped;
-    AR_wasm32_unknown_unknown = lib.getExe' llvmPackages.bintools-unwrapped "llvm-ar";
     VITE_APP_VERSION = finalAttrs.version;
     SABLE_BUILD_FLAVOR = "stable";
     # no sourcemaps, they're about a third of the output and only useful with sentry
     SABLE_FOSS = "1";
   };
 
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p src/generated/wasm
+    cp -r --no-preserve=mode ${sable-next-wasm}/. src/generated/wasm/
+
+    pnpm exec vite build
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/sa/sable-next-wasm/package.nix b/pkgs/by-name/sa/sable-next-wasm/package.nix
new file mode 100644
index 000000000000..a7f398f8a6c2
--- /dev/null
+++ b/pkgs/by-name/sa/sable-next-wasm/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  cargo,
+  rustc,
+  sable-next-unwrapped,
+  pnpm_12,
+  pnpmConfigHook,
+  nodejs-slim_26,
+  wasm-bindgen-cli_0_2_130,
+  llvmPackages,
+  binaryen,
+}:
+
+let
+  pnpm = pnpm_12;
+  nodejs = nodejs-slim_26;
+  wasm-bindgen-cli = wasm-bindgen-cli_0_2_130;
+in
+stdenv.mkDerivation (_finalAttrs: {
+  pname = "sable-next-wasm";
+  inherit (sable-next-unwrapped)
+    version
+    src
+    patches
+    cargoDeps
+    pnpmDeps
+    ;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pnpm
+    pnpmConfigHook
+    nodejs
+    wasm-bindgen-cli
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+    rustPlatform.bindgenHook
+    llvmPackages.bintools
+    binaryen
+  ];
+
+  env = {
+    AR_wasm32_unknown_unknown = lib.getExe' llvmPackages.bintools-unwrapped "llvm-ar";
+    CC_wasm32_unknown_unknown = lib.getExe llvmPackages.clang-unwrapped;
+    SABLE_WASM_OUTPUT = lib.placeholder "out";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run wasm:build
+
+    runHook postBuild
+  '';
+
+  meta = {
+    inherit (sable-next-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
