From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencode-browse: 0.1.5 -> 0.4.0, build from source
Date: Sun, 08 Nov 2026 20:40:42 +0000
Message-ID: <585097.patch.8d9fc0c0897e@nixpkgs.nixlore.dev>
In-Reply-To: <585097@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097/commits/8d9fc0c0897e1cfa205bd46d1c5984c4cd0583bf
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3 Astra)
---
 pkgs/by-name/op/opencode-browse/package.nix | 85 +++++++++------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
index 7e68f0fb3aee..f61df20d1f62 100644
--- a/pkgs/by-name/op/opencode-browse/package.nix
+++ b/pkgs/by-name/op/opencode-browse/package.nix
@@ -1,65 +1,47 @@
 {
   lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  makeWrapper,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
   jq,
   coreutils,
 }:
 
-let
-  # The Rust CLI is published as one native npm package per platform.
-  # The @opencode/browse npm package is now only a Node.js launcher.
-  targets = {
-    x86_64-linux = {
-      name = "linux-x64";
-      hash = "sha512-4C5eUD1WkeozFRTsnSWRCzeMHbVs3FOp2QEI5+/yqJSFy00Sc+E7YvC01lSnEEmdWy85AMUCsrqqwNAFJTGa1A==";
-    };
-    aarch64-linux = {
-      name = "linux-arm64";
-      hash = "sha512-EEOo0Sk4jDtifLW40CHjMiGlRgOW/SSNXtqUnomppXUqIVGDmlXRzPkQrm/26t0lwZOUdSkxro0yAML80Tw9nA==";
-    };
-    x86_64-darwin = {
-      name = "darwin-x64";
-      hash = "sha512-ZjWAlCYzHdaMntuZeOZbKW9XEZ8sWxvpmeNzc5s5aTIEG6t2VNDmlHrER7oCg2Z+8kzLTOS29qkNhWNnsU+pbQ==";
-    };
-    aarch64-darwin = {
-      name = "darwin-arm64";
-      hash = "sha512-c3jdW5KyvTkfLPThVxowNaHydLd8asiUvb85sSvfSrLRaBpECFrpNO+OICUZnebsHc/hDX9rXZ2DahkYN5+dKA==";
-    };
-  };
-  target = targets.${stdenv.hostPlatform.system};
-in
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "opencode-browse";
-  version = "0.1.5";
-  strictDeps = true;
+  version = "0.4.0";
   __structuredAttrs = true;
 
-  src = fetchurl {
-    url = "https://registry.npmjs.org/@opencode/browse-${target.name}/-/browse-${target.name}-${finalAttrs.version}.tgz";
-    inherit (target) hash;
+  src = fetchFromGitHub {
+    owner = "anomalyco";
+    repo = "browse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Jo+bZHBcBQsBGRzvGEZblc01Ywm+k5nKvKr2KdoQa08=";
   };
 
-  sourceRoot = "package";
-  dontBuild = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    jq
-    coreutils
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+  sourceRoot = "${finalAttrs.src.name}/rust";
+  cargoHash = "sha256-YNt+tMgSGua4dGsxd6gpw/jK5HfEtQdLgS/rhBx/wQA=";
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 bin/browse "$out/bin/browse"
-    runHook postInstall
+  # The integration suites launch real browsers and exercise self-updates.
+  checkType = "debug";
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+  ];
+  preCheck = ''
+    # The Linux relay test distinguishes true from false by inode. Both link
+    # to the same multicall executable in nixpkgs.
+    mkdir -p "$TMPDIR/test-bin"
+    cp "$(type -P true)" "$TMPDIR/test-bin/true"
+    export PATH="$TMPDIR/test-bin:$PATH"
   '';
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeInstallCheckInputs = [
+    coreutils
+    jq
+  ];
+
   # Nix owns updates; do not let the upstream updater replace this binary.
   postFixup = ''
     wrapProgram "$out/bin/browse" --set OPENCODE_BROWSER_AUTO_UPDATE off
@@ -87,7 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ repparw ];
     mainProgram = "browse";
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    platforms = builtins.attrNames targets;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
   };
 })
