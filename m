From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seanime: add update script
Date: Wed, 23 Dec 2026 07:01:01 +0000
Message-ID: <606299.patch.1b2d13b26d00@nixpkgs.nixlore.dev>
In-Reply-To: <606299@nixpkgs.nixlore.dev>
References: <606299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606299/commits/1b2d13b26d00f24bcc0b10a1660e3f90b67a5563
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seanime/mpv-prism.nix |  4 +++-
 pkgs/by-name/se/seanime/package.nix   |  9 +++++---
 pkgs/by-name/se/seanime/update.sh     | 31 +++++++++++++++++++++++++++
 3 files changed, 40 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/se/seanime/update.sh

diff --git a/pkgs/by-name/se/seanime/mpv-prism.nix b/pkgs/by-name/se/seanime/mpv-prism.nix
index a063f0c69548..cf1e47d30798 100644
--- a/pkgs/by-name/se/seanime/mpv-prism.nix
+++ b/pkgs/by-name/se/seanime/mpv-prism.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "0.1.9"; # pinned in mpv-prism.lock.json at repo root, bump alongside seanime
+  version = "0.1.10";
 
   sources = {
     x86_64-linux = fetchzip {
@@ -33,6 +33,8 @@ stdenv.mkDerivation {
     sources.${stdenv.hostPlatform.system}
       or (throw "mpv-prism: unsupported system ${stdenv.hostPlatform.system}");
 
+  passthru = { inherit sources; };
+
   dontConfigure = true;
   dontBuild = true;
 
diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
index 7eeab58075c4..eb26a42138a6 100644
--- a/pkgs/by-name/se/seanime/package.nix
+++ b/pkgs/by-name/se/seanime/package.nix
@@ -6,7 +6,6 @@
   ffmpeg,
   makeBinaryWrapper,
   fetchNpmDeps,
-  nix-update-script,
   stdenv,
 
   makeDesktopItem,
@@ -92,6 +91,12 @@ buildGo127Module (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
   '';
 
+  passthru = {
+    inherit denshi-electron mpv-prism;
+    web = seanime-web { };
+    updateScript = ./update.sh;
+  };
+
   passthru.denshi = buildNpmPackage {
     pname = "seanime-denshi";
 
@@ -216,8 +221,6 @@ buildGo127Module (finalAttrs: {
     ];
   };
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Open-source media server for anime and manga";
     homepage = "https://seanime.app";
diff --git a/pkgs/by-name/se/seanime/update.sh b/pkgs/by-name/se/seanime/update.sh
new file mode 100755
index 000000000000..c9e505f4e9f7
--- /dev/null
+++ b/pkgs/by-name/se/seanime/update.sh
@@ -0,0 +1,31 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq nix-update common-updater-scripts
+
+set -euo pipefail
+
+dir=pkgs/by-name/se/seanime
+
+nix-update seanime --subpackage web
+# seperate run for denshi, both get updated at the same time upstream
+nix-update seanime.denshi --version=skip
+
+src=$(nix-build --no-link -A seanime.src)
+electronVersion=$(jq -er .devDependencies.electron "$src/seanime-denshi/package.json")
+mpvPrismVersion=$(jq -er .version "$src/mpv-prism.lock.json")
+
+updatePlatform() {
+  local system=$1 tag=$2
+  local url=https://seanime.app/assets/electron/v$electronVersion/electron-v$electronVersion-$tag.zip
+  local hash
+
+  hash=$(nix --extra-experimental-features nix-command store prefetch-file --json "$url" | jq -er .hash)
+  update-source-version seanime.denshi-electron "$electronVersion" "$hash" \
+    --system="$system" --file="$dir/electron.nix" --ignore-same-version
+
+  # a new mpv-prism release can ship identical native binaries
+  update-source-version seanime.mpv-prism "$mpvPrismVersion" \
+    --source-key="sources.$system" --file="$dir/mpv-prism.nix" --ignore-same-version --ignore-same-hash
+}
+
+updatePlatform x86_64-linux linux-x64
+updatePlatform aarch64-darwin darwin-arm64
