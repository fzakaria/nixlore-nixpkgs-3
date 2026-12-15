From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] excalidraw-cli: 0.2.0 -> 1.4.0
Date: Tue, 15 Dec 2026 07:41:50 +0000
Message-ID: <602668.patch.47b2953f9139@nixpkgs.nixlore.dev>
In-Reply-To: <602668@nixpkgs.nixlore.dev>
References: <602668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602668/commits/47b2953f91397d32281f139f6517987ac512a790
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update excalidraw-cli: 0.2.0 -> 1.4.0
- Track latest version and commit via npm registry (gitHead) instead of
  GitHub releases (https://github.com/excalidraw/cli/issues/15)

Fix: https://nixpkgs-update-logs.nixos.org/excalidraw-cli/2026-12-13.log
Diff: https://github.com/excalidraw/cli/compare/v0.2.0...a17ec1f9d1ad16004acd320cf81422f7138a4a36

Assisted-by: Crush (copilot/gemini-4-neon)
---
 pkgs/by-name/ex/excalidraw-cli/package.nix | 44 +++++++++++++++++++---
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ex/excalidraw-cli/package.nix b/pkgs/by-name/ex/excalidraw-cli/package.nix
index 6b2e56b5d32f..747678b06905 100644
--- a/pkgs/by-name/ex/excalidraw-cli/package.nix
+++ b/pkgs/by-name/ex/excalidraw-cli/package.nix
@@ -10,28 +10,37 @@
   npmHooks,
   util-linux,
   versionCheckHook,
-  nix-update-script,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jq,
+  nix-update,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "excalidraw-cli";
-  version = "0.2.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "excalidraw";
     repo = "cli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ZZu6xFh0C2GmrnKsBi08vlg9yCjNpetB81pveOKP2pE=";
+    rev = "a17ec1f9d1ad16004acd320cf81422f7138a4a36";
+    hash = "sha256-KedSpL8bxNcynfjSnWpipD82dLgMyH4Vciw1nEogZoE=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
+  postPatch = ''
+    substituteInPlace test/oauth.test.ts \
+      --replace-fail '#!/usr/bin/env node' '#!${lib.getExe nodejs}'
+  '';
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-74UpK2waLl5bAt3SS8vcT/35sDZtRUhR0U9xtF9t9Wc=";
+    hash = "sha256-h0BfcuMe+B95EKdHkb2oBRxZ9GzwDQtXWEwp/G1MoTA=";
   };
 
   nativeBuildInputs = [
@@ -62,7 +71,30 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "${finalAttrs.pname}-update";
+    runtimeInputs = [
+      common-updater-scripts
+      curl
+      jq
+      nix-update
+    ];
+    text = ''
+      attr="''${UPDATE_NIX_ATTR_PATH:-${finalAttrs.pname}}"
+      current_version="''${UPDATE_NIX_OLD_VERSION:-${finalAttrs.version}}"
+
+      meta="$(curl -fsSL https://registry.npmjs.org/@excalidraw/cli/latest)"
+      latest_version="$(jq -er .version <<< "$meta")"
+      revision="$(jq -er .gitHead <<< "$meta")"
+
+      if [[ "$current_version" == "$latest_version" ]]; then
+        exit 0
+      fi
+
+      update-source-version "$attr" "$latest_version" "${lib.fakeHash}" --rev="$revision"
+      nix-update "$attr" --version=skip
+    '';
+  });
 
   meta = {
     description = "Manage Excalidraw workspace resources through the public API and render scenes locally as PNG";
