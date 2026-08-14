From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draw-things: init at 26.1123.0
Date: Fri, 14 Aug 2026 23:15:38 +0000
Message-ID: <552816.patch.c8e960803dc0@nixpkgs.nixlore.dev>
In-Reply-To: <552816@nixpkgs.nixlore.dev>
References: <552816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552816/commits/c8e960803dc07c9571921a22a2ec155a1df7cb47
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Pi (GPT-6.3 Astra)
---
 pkgs/by-name/dr/draw-things/package.nix | 54 +++++++++++++++++++++++++
 pkgs/by-name/dr/draw-things/update.sh   | 34 ++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/dr/draw-things/package.nix
 create mode 100755 pkgs/by-name/dr/draw-things/update.sh

diff --git a/pkgs/by-name/dr/draw-things/package.nix b/pkgs/by-name/dr/draw-things/package.nix
new file mode 100644
index 000000000000..a28d7cb0df2e
--- /dev/null
+++ b/pkgs/by-name/dr/draw-things/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "draw-things";
+  version = "26.1123.0";
+
+  src = fetchurl rec {
+    # The CDN path carries the first eight hex digits of the archive's SHA-256.
+    url = "https://static.drawthings.ai/DrawThings-${finalAttrs.version}-${lib.substring 0 8 sha256}.zip";
+    sha256 = "5b18d53906bf29c7c6c98949e57c23f91af35a2e503def92b37620968e7a7ea0";
+  };
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications" "$out/bin"
+    mv "Draw Things.app" "$out/Applications/"
+    ln -s "$out/Applications/Draw Things.app/Contents/MacOS/DrawThings" \
+      "$out/bin/draw-things"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "On-device AI image and video generator";
+    longDescription = ''
+      Draw Things runs diffusion models locally on macOS to generate images
+      and videos. It supports text-to-image, image-to-image, inpainting,
+      outpainting, ControlNet, LoRA and custom models.
+    '';
+    homepage = "https://drawthings.ai/";
+    downloadPage = "https://drawthings.ai/downloads/";
+    changelog = "https://drawthings.ai/downloads/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "draw-things";
+    maintainers = with lib.maintainers; [ dfjay ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/dr/draw-things/update.sh b/pkgs/by-name/dr/draw-things/update.sh
new file mode 100755
index 000000000000..0e243d6ef169
--- /dev/null
+++ b/pkgs/by-name/dr/draw-things/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash curl gnused coreutils nix common-updater-scripts
+
+set -euo pipefail
+
+cd "$(dirname "$(readlink -f "$0")")/../../../.."
+
+latestUrl=$(curl -fsSL "https://drawthings.ai/downloads/" |
+    sed -nE 's|.*href="(https://static\.drawthings\.ai/DrawThings-[0-9.]+-[0-9a-f]{8}\.zip)".*|\1|p' |
+    sort -Vu | tail -1)
+
+if [[ -z "$latestUrl" ]]; then
+    echo "no download link found on https://drawthings.ai/downloads/" >&2
+    exit 1
+fi
+
+latestVersion=${latestUrl##*/DrawThings-}
+latestVersion=${latestVersion%%-*}
+
+currentVersion=$(nix --extra-experimental-features nix-command eval --raw -f . draw-things.version)
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+hash=$(nix-hash --type sha256 --to-base16 "$(nix-prefetch-url "$latestUrl")")
+
+if [[ "${latestUrl##*-}" != "${hash:0:8}.zip" ]]; then
+    echo "$latestUrl is no longer named after its SHA-256 (${hash:0:8})" >&2
+    exit 1
+fi
+
+update-source-version draw-things "$latestVersion" "$hash" --system=aarch64-darwin
