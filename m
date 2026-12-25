From: "Jake Park" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] md-viewer: init at 0.3.22
Date: Fri, 25 Dec 2026 13:37:08 +0000
Message-ID: <607218.patch.9b2a3515e431@nixpkgs.nixlore.dev>
In-Reply-To: <607218@nixpkgs.nixlore.dev>
References: <607218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607218/commits/9b2a3515e4319c73b1f0708e51fb2594d1ec9e2e
X-GitHub-Login: JakeHPark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/md/md-viewer/package.nix | 109 ++++++++++++++++++++++++++
 pkgs/by-name/md/md-viewer/update.sh   |  50 ++++++++++++
 2 files changed, 159 insertions(+)
 create mode 100644 pkgs/by-name/md/md-viewer/package.nix
 create mode 100755 pkgs/by-name/md/md-viewer/update.sh

diff --git a/pkgs/by-name/md/md-viewer/package.nix b/pkgs/by-name/md/md-viewer/package.nix
new file mode 100644
index 000000000000..357e18d778d6
--- /dev/null
+++ b/pkgs/by-name/md/md-viewer/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  dbus,
+  fontconfig,
+  glib,
+  libglvnd,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrender,
+  python3,
+  wayland,
+  xdg-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "md-viewer";
+  version = "0.3.22";
+
+  src = fetchurl {
+    url = "https://github.com/aydiler/md-viewer/releases/download/v${finalAttrs.version}/md-viewer-${finalAttrs.version}-linux-x86_64.tar.gz";
+    hash = "sha256-0O3/ySl7IEXvjUYT1Hzm1IX2NGeximB1QKAy2Ez1LY0=";
+  };
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 md-viewer "$out/bin/md-viewer"
+    install -Dm644 -t "$out/share/licenses/${finalAttrs.pname}" LICENSE THIRD_PARTY_NOTICES
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/md-viewer" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          dbus
+          fontconfig
+          libglvnd
+          libx11
+          libxcb
+          libxcursor
+          libxi
+          libxkbcommon
+          libxrender
+          wayland
+        ]
+      } \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          glib
+          (python3.withPackages (ps: [ ps.tkinter ]))
+          xdg-utils
+        ]
+      }
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "md-viewer";
+      desktopName = "Markdown Viewer";
+      comment = "Open and preview Markdown files";
+      exec = "md-viewer %f";
+      icon = "text-markdown";
+      categories = [
+        "Utility"
+        "TextTools"
+      ];
+      mimeTypes = [ "text/markdown" ];
+    })
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Desktop Markdown viewer with live reload, LaTeX math, and Mermaid diagrams";
+    homepage = "https://github.com/aydiler/md-viewer";
+    changelog = "https://github.com/aydiler/md-viewer/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.JakeHPark ];
+    mainProgram = "md-viewer";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/md/md-viewer/update.sh b/pkgs/by-name/md/md-viewer/update.sh
new file mode 100755
index 000000000000..bd50d77446db
--- /dev/null
+++ b/pkgs/by-name/md/md-viewer/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash coreutils curl gnused jq nix
+set -euo pipefail
+
+cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
+package=package.nix
+repo=aydiler/md-viewer
+
+current_version=$(sed -nE 's/^  version = "([0-9]+\.[0-9]+\.[0-9]+)";$/\1/p' "$package")
+current_hash=$(sed -nE 's/^    hash = "(sha256-[A-Za-z0-9+\/=]+)";$/\1/p' "$package")
+if [[ ! $current_version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ || ! $current_hash =~ ^sha256-[A-Za-z0-9+/]{43}=$ ]]; then
+  printf 'Could not identify one version and one SHA-256 pin in %s.\n' "$package" >&2
+  exit 1
+fi
+
+release=$(curl --fail --silent --show-error --location --retry 2 --max-time 30 \
+  "https://api.github.com/repos/$repo/releases/latest")
+version=$(jq -er '.tag_name | select(test("^v[0-9]+\\.[0-9]+\\.[0-9]+$")) | ltrimstr("v")' <<< "$release")
+asset="md-viewer-$version-linux-x86_64.tar.gz"
+url="https://github.com/$repo/releases/download/v$version/$asset"
+if ! digest=$(jq -er --arg asset "$asset" --arg url "$url" '
+  .assets[] | select(.name == $asset and .browser_download_url == $url)
+  | .digest | select(type == "string" and test("^sha256:[0-9a-f]{64}$"))
+  | ltrimstr("sha256:")
+' <<< "$release"); then
+  printf 'Release %s has no published SHA-256 for %s.\n' "$version" "$asset" >&2
+  exit 1
+fi
+hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$digest")
+
+if [[ $version == "$current_version" && $hash == "$current_hash" ]]; then
+  printf 'md-viewer %s is up to date.\n' "$version"
+  exit 0
+fi
+
+if [[ $version == "$current_version" ]]; then
+  printf 'The published checksum for %s changed. Review the release before changing the pin.\n' "$version" >&2
+  exit 1
+fi
+
+updated_package=$(mktemp .package.nix.XXXXXX)
+trap 'rm -f -- "$updated_package"' EXIT
+sed -E \
+  -e "s|^  version = .*;\$|  version = \"$version\";|" \
+  -e "s|^    hash = .*;\$|    hash = \"$hash\";|" \
+  "$package" > "$updated_package"
+nix-instantiate --parse "$updated_package" >/dev/null
+chmod --reference="$package" "$updated_package"
+mv -- "$updated_package" "$package"
+printf 'Updated md-viewer from %s to %s.\n' "$current_version" "$version"
