From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umoupen: init at 0.9.66
Date: Sun, 20 Dec 2026 15:41:54 +0000
Message-ID: <605094.patch.8b043f78efbb@nixpkgs.nixlore.dev>
In-Reply-To: <605094@nixpkgs.nixlore.dev>
References: <605094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605094/commits/8b043f78efbb13e734b51cbeb6f57c7ce6b745af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8b0d52765a801a0498d94300b9df52a3fd90881)
---
 pkgs/by-name/um/umoupen/package.nix | 102 ++++++++++++++++++++++++++++
 pkgs/by-name/um/umoupen/update.sh   |  30 ++++++++
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/um/umoupen/package.nix
 create mode 100755 pkgs/by-name/um/umoupen/update.sh

diff --git a/pkgs/by-name/um/umoupen/package.nix b/pkgs/by-name/um/umoupen/package.nix
new file mode 100644
index 000000000000..a406dd13b977
--- /dev/null
+++ b/pkgs/by-name/um/umoupen/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  appimageTools,
+  stdenvNoCC,
+  fetchurl,
+
+  makeBinaryWrapper,
+  unzip,
+}:
+
+let
+  pname = "umoupen";
+  appname = "Umoupen";
+  version = "0.9.66";
+
+  inherit (stdenvNoCC.hostPlatform) system;
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/umousoft/umoupen-releases/releases/download/v${version}/Umoupen-x86_64.AppImage";
+        hash = "sha256-vD3RLhIuY/NtgHgDH8TrXx+2WmxOqeFgoZu0dkMAFUY=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/umousoft/umoupen-releases/releases/download/v${version}/Umoupen-mac-arm.zip";
+        hash = "sha256-7TrXI8LJGD/wGa7fNl3Lb0yMwsfXW2oRQfd9C8dCgtE=";
+      };
+    }
+    .${system} or (throw "umoupen: ${system} is unsupported.");
+
+  meta = {
+    description = "Animation and drawing software for artists";
+    homepage = "https://umoupen.app/";
+    changelog = "https://github.com/umousoft/umoupen-releases/releases/tag/v${version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "umoupen";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      imurx
+    ];
+  };
+
+  passthru.updateScript = ./update.sh;
+in
+if stdenvNoCC.hostPlatform.isLinux then
+  appimageTools.wrapType2 (finalAttrs: {
+    inherit
+      pname
+      version
+      src
+      meta
+      passthru
+      ;
+
+    extraInstallCommands = ''
+      install -Dm 644 ${finalAttrs.contents}/umoupen.desktop -t $out/share/applications
+      install -Dm 644 ${finalAttrs.contents}/umoupen.png -t $out/share/icons/hicolor/512x512/apps
+      substituteInPlace $out/share/applications/umoupen.desktop \
+        --replace-fail 'Exec=Umoupen' 'Exec=umoupen'
+    '';
+
+    extraPkgs = pkgs: [
+      pkgs.ffmpeg
+    ];
+  })
+else
+  stdenvNoCC.mkDerivation (finalAttrs: {
+    inherit
+      pname
+      version
+      src
+      passthru
+      ;
+
+    meta = meta // {
+      mainDarwinApp = "${appname}.app";
+    };
+
+    nativeBuildInputs = [
+      makeBinaryWrapper
+      unzip
+    ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{Applications,bin}
+      cp -R '${appname}.app' $out/Applications/
+      makeBinaryWrapper "$out/Applications/${appname}.app/Contents/MacOS/main" "$out/bin/${finalAttrs.meta.mainProgram}"
+
+      runHook postInstall
+    '';
+
+    # Avoid invalidating signature
+    dontFixup = true;
+  })
diff --git a/pkgs/by-name/um/umoupen/update.sh b/pkgs/by-name/um/umoupen/update.sh
new file mode 100755
index 000000000000..93ac9e976b5c
--- /dev/null
+++ b/pkgs/by-name/um/umoupen/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert curl jq nix common-updater-scripts
+set -euo pipefail
+
+nix() { command nix --extra-experimental-features nix-command "$@"; }
+
+new_version="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/umousoft/umoupen-releases/releases/latest" | jq -r '.tag_name[1:]')"
+old_version="$(nix eval --raw -f . umoupen.version)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+    echo "Already up to date."
+    exit 0
+fi
+
+echo "Updating umoupen from $old_version to $new_version..."
+
+for pair in \
+    'x86_64-linux:x86_64.AppImage' \
+    'aarch64-darwin:mac-arm.zip'
+do
+    system="${pair%%:*}"
+    asset="Umoupen-${pair#*:}"
+
+    echo "Prefetching $asset..."
+    hash="$(nix store prefetch-file --json --hash-type sha256 \
+        "https://github.com/umousoft/umoupen-releases/releases/download/v$new_version/$asset" | jq -r '.hash')"
+
+    echo "$system ($asset): hash = $hash"
+    update-source-version umoupen "$new_version" "$hash" --system="$system" --ignore-same-version
+done
