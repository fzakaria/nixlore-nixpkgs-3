From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vscodium-from-source: add auto-updater and prevent IFD
Date: Thu, 26 Nov 2026 19:56:15 +0000
Message-ID: <593801.patch.409385533e04@nixpkgs.nixlore.dev>
In-Reply-To: <593801@nixpkgs.nixlore.dev>
References: <593801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593801/commits/409385533e04358ef3850d82a7a5fa0ca0572109
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi agent, deepseek-v4.1-flash-1017
---
 .../vscode/update-vscodium-from-source.sh     | 47 +++++++++++++++++++
 .../vscode/vscodium-from-source-meta.json     | 23 +++++++++
 .../vscode/vscodium-from-source-stable.json   |  4 ++
 .../editors/vscode/vscodium-from-source.nix   | 19 ++++----
 4 files changed, 84 insertions(+), 9 deletions(-)
 create mode 100755 pkgs/applications/editors/vscode/update-vscodium-from-source.sh
 create mode 100644 pkgs/applications/editors/vscode/vscodium-from-source-meta.json
 create mode 100644 pkgs/applications/editors/vscode/vscodium-from-source-stable.json

diff --git a/pkgs/applications/editors/vscode/update-vscodium-from-source.sh b/pkgs/applications/editors/vscode/update-vscodium-from-source.sh
new file mode 100755
index 000000000000..c11b7588985c
--- /dev/null
+++ b/pkgs/applications/editors/vscode/update-vscodium-from-source.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash cacert common-updater-scripts coreutils curl gnused jq nix nix-prefetch-github
+
+set -euo pipefail
+
+scriptDir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
+attr=vscodiumFromSource
+
+latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/VSCodium/vscodium/releases/latest | jq -r .tag_name)
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; $attr.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+  echo "package is up-to-date"
+  exit 0
+fi
+
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT
+
+curl --fail --silent --show-error -L \
+  "https://raw.githubusercontent.com/VSCodium/vscodium/refs/tags/$latestVersion/upstream/stable.json" \
+  | jq --sort-keys . > "$tmp/stable.json"
+vscodeRev=$(jq -r .commit "$tmp/stable.json")
+
+curl --fail --silent --show-error -L \
+  "https://raw.githubusercontent.com/Microsoft/vscode/$vscodeRev/.npmrc" > "$tmp/npmrc"
+electronVersion=$(sed -nE 's/^target="?([0-9.]+)"?$/\1/p' "$tmp/npmrc")
+
+curl --fail --silent --show-error -L \
+  "https://raw.githubusercontent.com/Microsoft/vscode/$vscodeRev/product.json" \
+  | jq --arg electronVersion "$electronVersion" \
+    '{ electronVersion: $electronVersion, builtInExtensions: [ .builtInExtensions[] | { name, version, sha256, repo } ] }' \
+    > "$tmp/meta.json"
+
+srcHash=$(nix-prefetch-github --rev "$latestVersion" VSCodium vscodium | jq -r .hash)
+vscodeHash=$(nix-prefetch-github --rev "$vscodeRev" Microsoft vscode | jq -r .hash)
+
+update-source-version "$attr" "$latestVersion" "$srcHash"
+
+mv "$tmp/stable.json" "$scriptDir/vscodium-from-source-stable.json"
+mv "$tmp/meta.json" "$scriptDir/vscodium-from-source-meta.json"
+
+update-source-version "$attr" "" "$vscodeHash" --source-key=vscodeSrc --ignore-same-version --ignore-same-hash
+update-source-version "$attr" "" --source-key=npmCache --ignore-same-version
diff --git a/pkgs/applications/editors/vscode/vscodium-from-source-meta.json b/pkgs/applications/editors/vscode/vscodium-from-source-meta.json
new file mode 100644
index 000000000000..38d9642ccc15
--- /dev/null
+++ b/pkgs/applications/editors/vscode/vscodium-from-source-meta.json
@@ -0,0 +1,23 @@
+{
+  "electronVersion": "43.7.7",
+  "builtInExtensions": [
+    {
+      "name": "ms-vscode.js-debug-companion",
+      "version": "1.1.3",
+      "sha256": "7380a890787452f14b2db7835dfa94de538caf358ebc263f9d46dd68ac52de93",
+      "repo": "https://github.com/microsoft/vscode-js-debug-companion"
+    },
+    {
+      "name": "ms-vscode.js-debug",
+      "version": "1.140.0",
+      "sha256": "d535f02a47031671f8c988bb7e79d6fec1a881883d9c9fa15ff81f28eae98500",
+      "repo": "https://github.com/microsoft/vscode-js-debug"
+    },
+    {
+      "name": "ms-vscode.vscode-js-profile-table",
+      "version": "1.0.11",
+      "sha256": "a962a1e6a3baf74c9354b7f47fa96e6d6f0423a63bff55d7f976b6134a748ae9",
+      "repo": "https://github.com/microsoft/vscode-js-profile-visualizer"
+    }
+  ]
+}
diff --git a/pkgs/applications/editors/vscode/vscodium-from-source-stable.json b/pkgs/applications/editors/vscode/vscodium-from-source-stable.json
new file mode 100644
index 000000000000..489353b39936
--- /dev/null
+++ b/pkgs/applications/editors/vscode/vscodium-from-source-stable.json
@@ -0,0 +1,4 @@
+{
+  "commit": "e646868227c3e3a9e3f24277c8c7220be42c0be7",
+  "tag": "1.143.1"
+}
diff --git a/pkgs/applications/editors/vscode/vscodium-from-source.nix b/pkgs/applications/editors/vscode/vscodium-from-source.nix
index a500eb4b8dae..bbc966b24125 100644
--- a/pkgs/applications/editors/vscode/vscodium-from-source.nix
+++ b/pkgs/applications/editors/vscode/vscodium-from-source.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation (
   finalAttrs:
   let
 
+    stableJson = lib.importJSON ./vscodium-from-source-stable.json;
+    productMeta = lib.importJSON ./vscodium-from-source-meta.json;
+
     builtInExtensionVsix = lib.listToAttrs (
       map (ext: {
         name = ext.name;
@@ -53,7 +56,7 @@ stdenv.mkDerivation (
             toHashFormat = "sri";
           };
         };
-      }) (lib.importJSON "${finalAttrs.vscodeSrc}/product.json").builtInExtensions
+      }) productMeta.builtInExtensions
     );
 
     # The `vscode-*-packing` gulp task assembles the desktop app by merging the
@@ -62,11 +65,7 @@ stdenv.mkDerivation (
     # gulp-vinyl-zip), so repackage the nixpkgs-provided Electron, instead of
     # downloading the upstream prebuilt. ELECTRON_SKIP_BINARY_DOWNLOAD only
     # covers the npm `electron` package and does not stop this path
-    electronVersion = builtins.head (
-      builtins.match ".*target=\"([0-9.]+)\".*" (
-        builtins.replaceStrings [ "\n" ] [ " " ] (builtins.readFile "${finalAttrs.vscodeSrc}/.npmrc")
-      )
-    );
+    electronVersion = productMeta.electronVersion;
     electronPlatform = if stdenv.hostPlatform.isDarwin then "darwin" else "linux";
     electronArch =
       {
@@ -95,19 +94,19 @@ stdenv.mkDerivation (
   in
   {
     pname = "vscodium";
-    version = "1.143.17183";
+    version = "1.143.17232";
 
     src = fetchFromGitHub {
       owner = "VSCodium";
       repo = "vscodium";
       rev = finalAttrs.version;
-      hash = "sha256-wzOie7h/jwJL/dnM1z7k0cz7rSATVCQ6nsuPjcx1NWs=";
+      hash = "sha256-4zKukdMZewlsQqEGXhI5goAv9vo5WMwEsVm18hFzzUs=";
     };
 
     vscodeSrc = fetchFromGitHub {
       owner = "Microsoft";
       repo = "vscode";
-      rev = (lib.importJSON "${finalAttrs.src}/upstream/stable.json").commit;
+      rev = stableJson.commit;
       hash = "sha256-GuR+613RHZ876yC1e1glj0TC+4syMDG0SV7IVKY7S+4=";
     };
 
@@ -524,6 +523,8 @@ stdenv.mkDerivation (
 
     passthru = {
       inherit electron;
+      inherit (finalAttrs) vscodeSrc npmCache;
+      updateScript = ./update-vscodium-from-source.sh;
     };
 
     meta = {
