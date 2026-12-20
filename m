From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebelle: init at 8.5.1
Date: Sun, 20 Dec 2026 15:43:07 +0000
Message-ID: <605097.patch.9d39c5c3be1f@nixpkgs.nixlore.dev>
In-Reply-To: <605097@nixpkgs.nixlore.dev>
References: <605097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605097/commits/9d39c5c3be1fc525ee2dd20c1d8d7eb169a67c28
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94982dcb92b1e6b0cff429b62cf02a7e08c373b1)
---
 pkgs/by-name/re/rebelle/package.nix | 103 ++++++++++++++++++++++++++++
 pkgs/by-name/re/rebelle/update.sh   |  35 ++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/re/rebelle/package.nix
 create mode 100755 pkgs/by-name/re/rebelle/update.sh

diff --git a/pkgs/by-name/re/rebelle/package.nix b/pkgs/by-name/re/rebelle/package.nix
new file mode 100644
index 000000000000..0f58ce1e6ddf
--- /dev/null
+++ b/pkgs/by-name/re/rebelle/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  appimageTools,
+  stdenvNoCC,
+  fetchurl,
+
+  makeBinaryWrapper,
+  undmg,
+}:
+
+let
+  pname = "rebelle";
+  version = "8.5.1";
+  appname = "Rebelle ${lib.versions.major version}";
+
+  inherit (stdenvNoCC.hostPlatform) system;
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://escapemotions1.b-cdn.net/products/rebelle/update/dl.php?filename=Rebelle_v${version}_Linux.AppImage";
+        name = "Rebelle_v${version}_Linux.AppImage";
+        hash = "sha256-fgXvncKFgXxH8PX+H3TKWvca5aw9bMthY3QhEB/QDAg=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://escapemotions1.b-cdn.net/products/rebelle/update/dl.php?filename=Rebelle_v${version}_MacOS_64bit.dmg";
+        name = "Rebelle_v${version}_MacOS_64bit.dmg";
+        hash = "sha256-+y2sNfV7f/83yHLXfIud3DPIJEKE9FwgStNgu+N1SMo=";
+      };
+    }
+    .${system} or (throw "rebelle: ${system} is unsupported.");
+
+  meta = {
+    description = "Real media paint software for digital painting, with simulation of real-world color mixing, blending, wet-diffusion and drying.";
+    homepage = "https://www.escapemotions.com/products/rebelle";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "rebelle";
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
+      install -Dm 644 ${finalAttrs.contents}/com.escapemotions.rebelle.desktop -t $out/share/applications
+      install -Dm 644 ${finalAttrs.contents}/com.escapemotions.rebelle.png -t $out/share/icons/hicolor/256x256/apps
+      install -Dm 644 ${finalAttrs.contents}/usr/share/icons/hicolor/256x256/mimetypes/application-x-escapemotions-rebelle.png -t $out/share/icons/hicolor/256x256/mimetypes
+      install -Dm 644 ${finalAttrs.contents}/usr/share/metainfo/com.escapemotions.rebelle.appdata.xml -t $out/share/metainfo
+      install -Dm 644 ${finalAttrs.contents}/usr/share/mime/packages/com.escapemotions.rebelle.xml -t $out/share/mime/packages
+      substituteInPlace $out/share/applications/com.escapemotions.rebelle.desktop \
+        --replace-fail 'Exec=com.escapemotions.rebelle' 'Exec=rebelle'
+      echo "GenericName=Digital Painting" >> $out/share/applications/com.escapemotions.rebelle.desktop
+    '';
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
+      undmg
+    ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{Applications,bin}
+      cp -R '${appname}.app' $out/Applications/
+      makeBinaryWrapper "$out/Applications/${appname}.app/Contents/MacOS/${appname}" "$out/bin/${finalAttrs.meta.mainProgram}"
+
+      runHook postInstall
+    '';
+
+    # Avoid invalidating signature
+    dontFixup = true;
+  })
diff --git a/pkgs/by-name/re/rebelle/update.sh b/pkgs/by-name/re/rebelle/update.sh
new file mode 100755
index 000000000000..2e07148fb6e4
--- /dev/null
+++ b/pkgs/by-name/re/rebelle/update.sh
@@ -0,0 +1,35 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert curl jq xq-xml nix common-updater-scripts gnugrep
+set -euo pipefail
+
+nix() { command nix --extra-experimental-features nix-command "$@"; }
+
+
+new_version="$(curl -Ls https://www.escapemotions.com/products/rebelle/download.php | xq --no-pager -q 'h3 > div.support-nadpis.products' | head -n1 | grep -o '[0-9]\.[0-9]\.[0-9]')"
+if [ -z "$new_version" ]; then
+  echo "ERROR: failed to determine latest version"
+  exit 1
+fi
+old_version="$(nix eval --raw -f . rebelle.version)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+    echo "Already up to date."
+    exit 0
+fi
+
+echo "Updating rebelle from $old_version to $new_version..."
+
+for pair in \
+    'x86_64-linux:_Linux.AppImage' \
+    'aarch64-darwin:_MacOS_64bit.dmg'
+do
+    system="${pair%%:*}"
+    asset="${pair#*:}"
+
+    echo "Prefetching $asset..."
+    hash="$(nix store prefetch-file --json --hash-type sha256 \
+        "https://escapemotions1.b-cdn.net/products/rebelle/update/dl.php?filename=Rebelle_v${new_version}${asset}" | jq -r '.hash')"
+
+    echo "$system ($asset): hash = $hash"
+    update-source-version rebelle "$new_version" "$hash" --system="$system" --ignore-same-version
+done
