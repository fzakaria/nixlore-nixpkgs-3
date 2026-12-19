From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mistral-vibe-desktop: init at 1.13.0
Date: Sat, 19 Dec 2026 05:36:06 +0000
Message-ID: <604527.patch.d207c4efe5c9@nixpkgs.nixlore.dev>
In-Reply-To: <604527@nixpkgs.nixlore.dev>
References: <604527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604527/commits/d207c4efe5c97e69a0e495f834a25f26975b60b7
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Mistral Vibe CLI 3.2.3 (deepseek-v4-1-flash-1017)
Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 .../mi/mistral-vibe-desktop/darwin.nix        |  39 +++++
 .../by-name/mi/mistral-vibe-desktop/linux.nix | 162 ++++++++++++++++++
 .../mi/mistral-vibe-desktop/package.nix       |  39 +++++
 .../mi/mistral-vibe-desktop/sources.nix       |  19 ++
 .../by-name/mi/mistral-vibe-desktop/update.sh |  57 ++++++
 5 files changed, 316 insertions(+)
 create mode 100644 pkgs/by-name/mi/mistral-vibe-desktop/darwin.nix
 create mode 100644 pkgs/by-name/mi/mistral-vibe-desktop/linux.nix
 create mode 100644 pkgs/by-name/mi/mistral-vibe-desktop/package.nix
 create mode 100644 pkgs/by-name/mi/mistral-vibe-desktop/sources.nix
 create mode 100755 pkgs/by-name/mi/mistral-vibe-desktop/update.sh

diff --git a/pkgs/by-name/mi/mistral-vibe-desktop/darwin.nix b/pkgs/by-name/mi/mistral-vibe-desktop/darwin.nix
new file mode 100644
index 000000000000..3e0e4bb643b4
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe-desktop/darwin.nix
@@ -0,0 +1,39 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+
+  makeWrapper,
+  stdenvNoCC,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications $out/bin
+    cp -R Vibe.app $out/Applications
+    makeWrapper $out/Applications/Vibe.app/Contents/MacOS/Vibe $out/bin/${pname}
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/mi/mistral-vibe-desktop/linux.nix b/pkgs/by-name/mi/mistral-vibe-desktop/linux.nix
new file mode 100644
index 000000000000..97c10b009dda
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe-desktop/linux.nix
@@ -0,0 +1,162 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+
+  lib,
+  stdenv,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  dpkg,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libGL,
+  libappindicator,
+  libdrm,
+  libgbm,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libuuid,
+  libxkbcommon,
+  libxkbfile,
+  makeWrapper,
+  nspr,
+  nss,
+  pango,
+  patchelf,
+  pipewire,
+  systemdLibs,
+  wayland,
+  xdg-utils,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxscrnsaver,
+  libxshmfence,
+  libxtst,
+}:
+
+let
+  rpath =
+    lib.makeLibraryPath [
+      alsa-lib
+      at-spi2-atk
+      at-spi2-core
+      atk
+      cairo
+      cups
+      dbus
+      expat
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gtk3
+      libGL
+      libappindicator
+      libdrm
+      libgbm
+      libnotify
+      libpulseaudio
+      libsecret
+      libuuid
+      libxkbcommon
+      libxkbfile
+      nspr
+      nss
+      pango
+      pipewire
+      stdenv.cc.cc
+      systemdLibs
+      wayland
+      libx11
+      libxcb
+      libxcomposite
+      libxcursor
+      libxdamage
+      libxext
+      libxfixes
+      libxi
+      libxrandr
+      libxrender
+      libxscrnsaver
+      libxshmfence
+      libxtst
+    ]
+    + ":${lib.getLib stdenv.cc.cc}/lib64";
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  buildInputs = [ gtk3 ];
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    patchelf
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # The deb ships a setuid chrome-sandbox, so `dpkg -x` refuses to unpack it.
+    dpkg --fsys-tarfile $src | tar --extract
+
+    mkdir -p $out/lib
+    mv opt/Vibe $out/lib/mistral-vibe-desktop
+    mv usr/share $out/share
+
+    # Otherwise the Electron binary looks "suspicious" to the zygote
+    chmod -R g-w $out
+
+    for file in $(find $out -type f \( -perm /0111 -o -name "*.so*" \)); do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
+      patchelf --set-rpath ${rpath}:$out/lib/mistral-vibe-desktop "$file" || true
+    done
+
+    makeWrapper $out/lib/mistral-vibe-desktop/le-chat-desktop $out/bin/mistral-vibe-desktop \
+      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --add-flags "''${NIXOS_OZONE_WL:+''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
+
+    # The bundled desktop entry points at the upstream install prefix
+    mv $out/share/applications/ai.mistral.lechat.desktop.desktop $out/share/applications/${pname}.desktop
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail "Exec=/opt/Vibe/le-chat-desktop" "Exec=$out/bin/mistral-vibe-desktop" \
+      --replace-fail "Icon=le-chat-desktop" "Icon=${pname}"
+
+    mv $out/share/icons/hicolor/512x512/apps/le-chat-desktop.png $out/share/icons/hicolor/512x512/apps/${pname}.png
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/mi/mistral-vibe-desktop/package.nix b/pkgs/by-name/mi/mistral-vibe-desktop/package.nix
new file mode 100644
index 000000000000..644485c474fb
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe-desktop/package.nix
@@ -0,0 +1,39 @@
+{
+  callPackage,
+  fetchurl,
+  lib,
+  stdenvNoCC,
+}:
+
+let
+  inherit (stdenvNoCC.hostPlatform) system;
+  sources = import ./sources.nix { inherit fetchurl; };
+
+  pname = "mistral-vibe-desktop";
+
+  meta = {
+    description = "Desktop app for Vibe, the AI coding agent by Mistral AI";
+    longDescription = ''
+      Vibe Desktop runs Vibe coding sessions on your machine or in a cloud
+      sandbox, and lets you follow the agent's progress and review the changes
+      it makes in one app. Local sessions share the agent engine and the
+      session logs of the Vibe CLI.
+    '';
+    homepage = "https://mistral.ai/products/vibe/";
+    downloadPage = "https://chat.mistral.ai/download";
+    changelog = "https://docs.mistral.ai/resources/release-notes/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ nikopit ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "mistral-vibe-desktop";
+    mainDarwinApp = "Vibe.app";
+  };
+in
+callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit pname meta;
+  inherit (sources.${system} or sources.x86_64-linux) version src;
+}
diff --git a/pkgs/by-name/mi/mistral-vibe-desktop/sources.nix b/pkgs/by-name/mi/mistral-vibe-desktop/sources.nix
new file mode 100644
index 000000000000..3c8ed2a47c81
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe-desktop/sources.nix
@@ -0,0 +1,19 @@
+# Generated by ./update.sh - do not update manually!
+# Last updated: 2026-12-19
+{ fetchurl }:
+{
+  aarch64-darwin = {
+    version = "1.13.0";
+    src = fetchurl {
+      url = "https://storage.googleapis.com/mistralai-ci-desktop-app/vibe-1.13.0-arm64-mac.zip";
+      hash = "sha256-qSjb9VxGvq+/sR3SEoMS5xARJcyLZNtzh/zyQfS3l18=";
+    };
+  };
+  x86_64-linux = {
+    version = "1.13.0";
+    src = fetchurl {
+      url = "https://storage.googleapis.com/mistralai-ci-desktop-app/vibe-1.13.0-amd64-linux.deb";
+      hash = "sha256-L1gaxfBtSaRd8RyS97Mt/OuuUyH3VMOSMNj9QCNTC2E=";
+    };
+  };
+}
diff --git a/pkgs/by-name/mi/mistral-vibe-desktop/update.sh b/pkgs/by-name/mi/mistral-vibe-desktop/update.sh
new file mode 100755
index 000000000000..9020e157704d
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe-desktop/update.sh
@@ -0,0 +1,57 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash --pure -p cacert curl jq nix
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+# Electron publishes the artifacts, and an electron-builder feed describing
+# them, to a public GCS bucket. The download page on chat.mistral.ai sits behind
+# a bot challenge, so the fetcher cannot use it.
+bucket=https://storage.googleapis.com/mistralai-ci-desktop-app
+
+mac_yml=$(curl -sSf "$bucket/latest-mac.yml")
+linux_yml=$(curl -sSf "$bucket/latest-linux.yml")
+
+version=$(sed -n 's/^version: //p' <<<"$mac_yml" | head -n1)
+darwin_file=$(grep -oE 'vibe-[^ ]*arm64-mac\.zip' <<<"$mac_yml" | head -n1)
+linux_file=$(grep -oE 'vibe-[^ ]*amd64-linux\.deb' <<<"$linux_yml" | head -n1)
+
+if [[ -z "$version" || -z "$darwin_file" || -z "$linux_file" ]]; then
+  echo "could not read the latest release from $bucket/latest-{mac,linux}.yml" >&2
+  exit 1
+fi
+
+fetch_hash() {
+  local url=$1 hash
+  hash=$(nix-prefetch-url --type sha256 --name "$(basename "$url")" "$url")
+  nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$hash"
+}
+
+darwin_url="$bucket/$darwin_file"
+linux_url="$bucket/$linux_file"
+
+darwin_hash=$(fetch_hash "$darwin_url")
+linux_hash=$(fetch_hash "$linux_url")
+
+cat >sources.nix <<EOF
+# Generated by ./update.sh - do not update manually!
+# Last updated: $(date +%F)
+{ fetchurl }:
+{
+  aarch64-darwin = {
+    version = "$version";
+    src = fetchurl {
+      url = "$darwin_url";
+      hash = "$darwin_hash";
+    };
+  };
+  x86_64-linux = {
+    version = "$version";
+    src = fetchurl {
+      url = "$linux_url";
+      hash = "$linux_hash";
+    };
+  };
+}
+EOF
