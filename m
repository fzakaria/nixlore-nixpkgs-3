From: "Brian Meier" <129860790+brianjmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tend: init at 0.0.25
Date: Tue, 22 Dec 2026 21:32:29 +0000
Message-ID: <606153.patch.77bbae665087@nixpkgs.nixlore.dev>
In-Reply-To: <606153@nixpkgs.nixlore.dev>
References: <606153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606153/commits/77bbae66508772909b21079d5fd2c55849fabe4d
X-GitHub-Login: brianjmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/te/tend/package.nix  | 116 ++++++++++++++++++++++++++++++
 pkgs/by-name/te/tend/release.json |   7 ++
 pkgs/by-name/te/tend/update.sh    |  26 +++++++
 3 files changed, 149 insertions(+)
 create mode 100644 pkgs/by-name/te/tend/package.nix
 create mode 100644 pkgs/by-name/te/tend/release.json
 create mode 100755 pkgs/by-name/te/tend/update.sh

diff --git a/pkgs/by-name/te/tend/package.nix b/pkgs/by-name/te/tend/package.nix
new file mode 100644
index 000000000000..b10af3634a28
--- /dev/null
+++ b/pkgs/by-name/te/tend/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  copyDesktopItems,
+  coreutils,
+  dbus,
+  gitMinimal,
+  glib-networking,
+  gtk3,
+  libsoup_3,
+  openssh,
+  webkitgtk_4_1,
+}:
+
+let
+  release = lib.importJSON ./release.json;
+  systems = {
+    x86_64-linux = "linux-x64";
+    aarch64-linux = "linux-arm64";
+  };
+  system =
+    systems.${stdenv.hostPlatform.system}
+      or (throw "tend has no build for ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tend";
+  inherit (release) version;
+
+  src = fetchurl {
+    url = "https://github.com/brianjmeier/tend/releases/download/v${finalAttrs.version}/Tend-${finalAttrs.version}-${system}.tar.gz";
+    hash = release.hashes.${system};
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus
+    glib-networking
+    gtk3
+    libsoup_3
+    stdenv.cc.cc.lib
+    webkitgtk_4_1
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  # The daemon and its runtime carry their program after the ELF sections.
+  dontStrip = true;
+  # The window finds its files beside itself, so a wrapper runs it from there.
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r . $out/lib/tend
+    chmod -R u=rwX,go=rX $out/lib/tend
+    install -Dm644 share/tend/icon.png $out/share/icons/hicolor/512x512/apps/tend.png
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    makeWrapper $out/lib/tend/bin/tend-window $out/bin/tend "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gitMinimal
+          openssh
+        ]
+      }
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dev.tend";
+      desktopName = "Tend";
+      comment = "Gardens of agents";
+      exec = "tend";
+      icon = "tend";
+      categories = [ "Development" ];
+      startupWMClass = "tend-window";
+    })
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    [[ "$($out/lib/tend/bin/tend-daemon --version)" == ${finalAttrs.version}+* ]]
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Gardens of coding agents on your own computer";
+    homepage = "https://tend.brianmeier.dev";
+    changelog = "https://github.com/brianjmeier/tend/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.attrNames systems;
+    maintainers = with lib.maintainers; [ brianjmeier ];
+    mainProgram = "tend";
+  };
+})
diff --git a/pkgs/by-name/te/tend/release.json b/pkgs/by-name/te/tend/release.json
new file mode 100644
index 000000000000..f924b4f0b95d
--- /dev/null
+++ b/pkgs/by-name/te/tend/release.json
@@ -0,0 +1,7 @@
+{
+  "version": "0.0.25",
+  "hashes": {
+    "linux-x64": "sha256-JcWjqE6xJTFRq9Jds21Pp0AWgUxxu50WQBGRywUs4VM=",
+    "linux-arm64": "sha256-Ionx6RpdH6dot6oyemQEjooX5Wi/8jewxHbHtovLUwA="
+  }
+}
diff --git a/pkgs/by-name/te/tend/update.sh b/pkgs/by-name/te/tend/update.sh
new file mode 100755
index 000000000000..c7700e9bb1a0
--- /dev/null
+++ b/pkgs/by-name/te/tend/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl gawk jq
+# shellcheck shell=bash
+set -euo pipefail
+
+here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
+# nixpkgs runs the store's copy of this script, from the root of its own checkout.
+if [[ "$here" == /nix/store* ]]; then here=$PWD/pkgs/by-name/te/tend; fi
+releases=https://github.com/brianjmeier/tend/releases
+
+latest=$(curl -fsSL -o /dev/null -w '%{url_effective}' "$releases/latest")
+version=${latest##*/v}
+[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "$latest names no stable version" >&2; exit 1; }
+sums=$(curl -fsSL "$releases/download/v$version/SHA256SUMS")
+
+hash_of() {
+  local hex
+  hex=$(awk -v name="Tend-$version-$1.tar.gz" '{ sub(/^[*]?([.]\/)?/, "", $2) } $2 == name { print $1 }' <<<"$sums")
+  [[ "$hex" =~ ^[0-9a-f]{64}$ ]] || { echo "SHA256SUMS of v$version names no $1 archive" >&2; exit 1; }
+  echo "sha256-$(basenc --base16 -d <<<"${hex^^}" | base64 -w0)"
+}
+x64=$(hash_of linux-x64)
+arm64=$(hash_of linux-arm64)
+
+jq -n --arg version "$version" --arg x64 "$x64" --arg arm64 "$arm64" \
+  '{ version: $version, hashes: { "linux-x64": $x64, "linux-arm64": $arm64 } }' >"$here/release.json"
