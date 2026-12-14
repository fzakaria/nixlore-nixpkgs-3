From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ardia-bin: init at 0.2.51
Date: Mon, 14 Dec 2026 15:49:34 +0000
Message-ID: <602369.patch.bcd980c70625@nixpkgs.nixlore.dev>
In-Reply-To: <602369@nixpkgs.nixlore.dev>
References: <602369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602369/commits/bcd980c70625662b54b927680942ae4944a3b5eb
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214154934.DnqAckH8tU4USKvmoLmqzrAHmLHDccL6p0o_atRV8XY@z>

Assisted-by: T3 Code (Muse Ember 1.1)
---
 pkgs/by-name/ar/ardia-bin/package.nix | 163 ++++++++++++++++++++++++++
 pkgs/by-name/ar/ardia-bin/update.sh   |  35 ++++++
 2 files changed, 198 insertions(+)
 create mode 100644 pkgs/by-name/ar/ardia-bin/package.nix
 create mode 100755 pkgs/by-name/ar/ardia-bin/update.sh

diff --git a/pkgs/by-name/ar/ardia-bin/package.nix b/pkgs/by-name/ar/ardia-bin/package.nix
new file mode 100644
index 000000000000..42505c87eb4e
--- /dev/null
+++ b/pkgs/by-name/ar/ardia-bin/package.nix
@@ -0,0 +1,163 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  alsa-lib,
+  atk,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  glib,
+  libX11,
+  libXcomposite,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXrandr,
+  libgbm,
+  libglvnd,
+  libxcb,
+  libxkbcommon,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  systemdLibs,
+  wayland,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ardia-bin";
+  version = "0.2.51";
+  strictDeps = true;
+
+  # Linux x86_64 standalone tarball (also published as .deb/.rpm/AppImage).
+  # Its lib/ardia/cli/ bundle is the same CLI tarball fetched separately
+  # below, unpacked here so dispatch needs no mutable install step.
+  src = fetchurl {
+    url = "https://github.com/ardia-browser/ardia/releases/download/v${finalAttrs.version}/Ardia-${finalAttrs.version}-linux-x64.tar.xz";
+    hash = "sha256-+mrvpR/2urPtmVXJZDXZU2diLowMl0ZnX54V+/dlikg=";
+  };
+
+  cliSrc = fetchurl {
+    url = "https://github.com/ardia-browser/ardia/releases/download/v${finalAttrs.version}/ardia-cli-${finalAttrs.version}-linux-x64.tar.gz";
+    hash = "sha256-7UUy81G8nJiqD18W7YUdWfkZPLAzQXG3aZewJZI2Vuo=";
+  };
+
+  sourceRoot = "ardia";
+  dontBuild = true;
+
+  # Strip corrupts the CLI's Bun payload in ardia-core: a stripped copy
+  # fails every subcommand with `Script not found "<command>"`.
+  dontStrip = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    atk
+    at-spi2-atk
+    at-spi2-core
+    cairo
+    cups
+    dbus.lib
+    expat
+    glib
+    libX11
+    libXcomposite
+    libXdamage
+    libXext
+    libXfixes
+    libXrandr
+    libgbm
+    libxcb
+    libxkbcommon
+    nspr
+    nss
+    pango
+    stdenv.cc.cc.lib
+    systemdLibs
+  ];
+
+  # Bundled Chromium libraries (libEGL, libvulkan, libwayland-client) sit
+  # beside the main binary and are found through its $ORIGIN rpath.
+  autoPatchelfFlags = [ "--preserve-origin" ];
+
+  # The bundled Qt shims are dlopened only when Qt5/Qt6 is present.
+  autoPatchelfIgnoreMissingDeps = [
+    "libQt5Core.so.5"
+    "libQt5Gui.so.5"
+    "libQt5Widgets.so.5"
+    "libQt6Core.so.6"
+    "libQt6Gui.so.6"
+    "libQt6Widgets.so.6"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p \
+      "$out/lib/ardia" \
+      "$out/bin" \
+      "$out/share/applications" \
+      "$out/share/icons/hicolor/256x256/apps"
+    cp -R lib/ardia/. "$out/lib/ardia/"
+    cp share/applications/*.desktop "$out/share/applications/"
+    cp share/icons/hicolor/256x256/apps/ardia.png \
+      "$out/share/icons/hicolor/256x256/apps/ardia.png"
+
+    # Upstream's mutable CLI install layout, reconstructed in the store.
+    # ardia-launch delegates to $ARDIA_CLI_HOME/current/bin/ardia when an
+    # argument names a CLI command, so the single `ardia` entry point
+    # dispatches exactly as an upstream install does.
+    cliHome="$out/lib/ardia-cli-home"
+    mkdir -p "$cliHome/${finalAttrs.version}"
+    tar -xzf ${finalAttrs.cliSrc} -C "$cliHome/${finalAttrs.version}" --strip-components=1
+    ln -s ${finalAttrs.version} "$cliHome/current"
+
+    # The GPUI host dlopens libwayland-egl.so and ANGLE dlopens
+    # libEGL.so.1; without these on the loader path no window ever maps
+    # (verified live: process runs, niri shows no Ardia surface).
+    makeWrapper "$out/lib/ardia/ardia-launch" "$out/bin/ardia" \
+      --set-default ARDIA_CLI_HOME "$cliHome" \
+      --prefix LD_LIBRARY_PATH : ${libglvnd}/lib:${mesa}/lib:${wayland}/lib \
+      --set-default __EGL_VENDOR_LIBRARY_DIRS ${mesa}/share/glvnd/egl_vendor.d
+    ln -s ../lib/ardia-cli-home/current/bin/ardia "$out/bin/ardia-cli"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+    test -x "$out/bin/ardia"
+    test -x "$out/lib/ardia/ardia-launch"
+    grep -q '^Exec=ardia ' "$out/share/applications/ardia.desktop"
+    test "$("$out/bin/ardia-cli" --version)" = "ardia 0.9.0"
+    "$out/bin/ardia-cli" browse --help >/dev/null
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Chromium browser with Arc-style sidebar and agent CLI control";
+    homepage = "https://github.com/ardia-browser/ardia";
+    changelog = "https://github.com/ardia-browser/ardia/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ repparw ];
+    mainProgram = "ardia";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/ar/ardia-bin/update.sh b/pkgs/by-name/ar/ardia-bin/update.sh
new file mode 100755
index 000000000000..c13b957109bf
--- /dev/null
+++ b/pkgs/by-name/ar/ardia-bin/update.sh
@@ -0,0 +1,35 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts nix
+# shellcheck shell=bash
+
+set -euo pipefail
+
+BASEDIR="$(dirname "$0")/../../../.."
+
+latest_version=$(
+  curl --silent ${GITHUB_TOKEN:+--user ":$GITHUB_TOKEN"} \
+    https://api.github.com/repos/ardia-browser/ardia/releases/latest \
+    | jq -r '.tag_name'
+)
+latest_version="${latest_version#v}"
+
+current_version="$(
+  nix-instantiate --eval -E "with import ${BASEDIR} {}; lib.getVersion ardia-bin" \
+    | tr -d '"'
+)"
+
+if [[ "$latest_version" == "$current_version" ]]; then
+  echo "ardia-bin is up to date: $current_version"
+  exit 0
+fi
+
+src_url="https://github.com/ardia-browser/ardia/releases/download/v${latest_version}/Ardia-${latest_version}-linux-x64.tar.xz"
+cli_url="https://github.com/ardia-browser/ardia/releases/download/v${latest_version}/ardia-cli-${latest_version}-linux-x64.tar.gz"
+
+src_hash=$(nix-hash --type sha256 --to-sri "$(nix-prefetch-url "$src_url")")
+cli_hash=$(nix-hash --type sha256 --to-sri "$(nix-prefetch-url "$cli_url")")
+
+(cd "$BASEDIR" && update-source-version ardia-bin "$latest_version" "$src_hash")
+(cd "$BASEDIR" && update-source-version ardia-bin "$latest_version" "$cli_hash" --source-key=cliSrc --ignore-same-version)
+
+echo "ardia-bin: $current_version -> $latest_version (src: $src_hash, cliSrc: $cli_hash)"
