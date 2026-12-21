From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grok-bot: init at 1.14.0
Date: Mon, 21 Dec 2026 02:55:29 +0000
Message-ID: <605322.patch.7a137f48a54f@nixpkgs.nixlore.dev>
In-Reply-To: <605322@nixpkgs.nixlore.dev>
References: <605322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605322/commits/7a137f48a54f7fa78dd1fc9b599da32d22be5b99
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Grok Bot desktop client for Linux and aarch64-darwin.

Assisted-by: Grok Build (Grok 4.7)
---
 pkgs/by-name/gr/grok-bot/package.nix | 281 +++++++++++++++++++++++++++
 pkgs/by-name/gr/grok-bot/update.sh   |  58 ++++++
 2 files changed, 339 insertions(+)
 create mode 100644 pkgs/by-name/gr/grok-bot/package.nix
 create mode 100755 pkgs/by-name/gr/grok-bot/update.sh

diff --git a/pkgs/by-name/gr/grok-bot/package.nix b/pkgs/by-name/gr/grok-bot/package.nix
new file mode 100644
index 000000000000..87c3964d206e
--- /dev/null
+++ b/pkgs/by-name/gr/grok-bot/package.nix
@@ -0,0 +1,281 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  python3,
+  autoPatchelfHook,
+  undmg,
+  makeWrapper,
+  buildPackages,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  fontconfig,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  krb5,
+  libdbusmenu,
+  libdrm,
+  libgbm,
+  libglvnd,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libuuid,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxtst,
+  nspr,
+  nss,
+  pango,
+  pciutils,
+  pipewire,
+  systemdLibs,
+  wayland,
+  xdg-utils,
+  commandLineArgs ? "",
+}:
+let
+  version = "1.14.0";
+  commitSha = "ca06e62d39cec89bf1a79e14035cdf8ff12a959e";
+
+  throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
+
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://downloads.cursor.com/grokbot/stable/${commitSha}/linux/x64/grok-bot_${version}_amd64.deb";
+      hash = "sha256-3GGLAp9you1sUm6aoFG/vd6TPsgYgyIrkuEMvNQjbVU=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://downloads.cursor.com/grokbot/stable/${commitSha}/linux/arm64/grok-bot_${version}_arm64.deb";
+      hash = "sha256-36EgL3Uj/dFJR1g8O+E++w7yeetDUSmJhHs6moBXO7c=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://downloads.cursor.com/grokbot/stable/darwin-arm64/${version}/Grok_Bot_${version}.dmg";
+      hash = "sha256-tMfFNsHEnZiK5je42TzZeKHSZuo4ifc+g/RirmCwqo8=";
+    };
+  };
+
+  src = sources.${stdenvNoCC.hostPlatform.system} or throwSystem;
+
+  meta = {
+    description = "Desktop client for Grok Bot";
+    homepage = "https://grok.com/product/bot";
+    downloadPage = "https://grok.com/bot/download";
+    changelog = "https://grok.com/product/changelog";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [ crertel ];
+    platforms = lib.attrNames sources;
+    mainProgram = "grok-bot";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+
+  passthru = {
+    updateScript = ./update.sh;
+    inherit commitSha;
+  };
+
+  linux = stdenv.mkDerivation {
+    pname = "grok-bot";
+    inherit
+      version
+      src
+      meta
+      passthru
+      ;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    # Keep the unpacked deb out of the build root. Structured attrs drop a
+    # generated .attrs.sh there, and stdenv would treat its timestamp as
+    # SOURCE_DATE_EPOCH.
+    sourceRoot = "unpacked";
+
+    unpackPhase = ''
+      runHook preUnpack
+      mkdir unpacked
+      dpkg-deb -x "$src" unpacked
+      runHook postUnpack
+    '';
+
+    nativeBuildInputs = [
+      dpkg
+      python3
+      autoPatchelfHook
+      (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
+    ];
+
+    buildInputs = [
+      alsa-lib
+      at-spi2-atk
+      at-spi2-core
+      atk
+      cairo
+      cups
+      dbus
+      expat
+      glib
+      gtk3
+      libgbm
+      libx11
+      libxcb
+      libxcomposite
+      libxdamage
+      libxext
+      libxfixes
+      libxkbcommon
+      libxrandr
+      nspr
+      nss
+      pango
+      (lib.getLib stdenv.cc.cc)
+      systemdLibs
+    ];
+
+    runtimeDependencies = [
+      fontconfig.lib
+      gdk-pixbuf
+      krb5
+      libdbusmenu
+      libdrm
+      libglvnd
+      libnotify
+      libpulseaudio
+      libsecret
+      (lib.getLib libuuid)
+      libxcursor
+      libxscrnsaver
+      libxtst
+      pciutils
+      pipewire
+      wayland
+    ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    # Anything installed outside /opt/Grok Bot is treated as an AppImage and
+    # updates itself. The store path cannot be that directory, so report a
+    # repository-less .deb install and skip the dpkg ownership probe.
+    postPatch = ''
+      python3 - "opt/Grok Bot/resources/app.asar" <<'PY'
+      import pathlib, sys
+      path = pathlib.Path(sys.argv[1])
+      data = path.read_bytes()
+      old = (
+          b'if(e.execPath.startsWith(Vot)){let r=e.fileExists(Hot)?"deb":"rpm";'
+          b'return{kind:"package-managed",packageFormat:r,hasPackageRepo:e.fileExists(az[r])}}'
+          b'return{kind:"unmanaged"}'
+      )
+      managed = b'if(!0){let r="deb";return{kind:"package-managed",packageFormat:r,hasPackageRepo:!1}}'
+      tail = b'return{kind:"unmanaged"}'
+      pad = len(old) - len(managed) - len(tail)
+      if pad < 1:
+          raise SystemExit("install-kind patch does not fit")
+      new = managed + b" " * pad + tail
+      ownership = b'n?.kind==="package-managed"&&e.gate.disabledReason===null'
+      ownership_new = b'n?.kind!=="package-managed"&&e.gate.disabledReason===null'
+      for label, src, dst in (
+          ("install-kind", old, new),
+          ("ownership", ownership, ownership_new),
+      ):
+          count = data.count(src)
+          if count != 1:
+              raise SystemExit(f"{label} patch matched {count} times")
+          if len(src) != len(dst):
+              raise SystemExit(f"{label} patch changed the asar size")
+          data = data.replace(src, dst, 1)
+      path.write_bytes(data)
+      PY
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/lib/grok-bot" "$out/bin" "$out/share"
+      cp -a "opt/Grok Bot/." "$out/lib/grok-bot/"
+      cp -a usr/share/icons "$out/share/"
+      install -Dm644 usr/share/applications/grok-bot.desktop "$out/share/applications/grok-bot.desktop"
+      substituteInPlace "$out/share/applications/grok-bot.desktop" \
+        --replace-fail "Exec=grok-bot -- %U" "Exec=$out/bin/grok-bot -- %U"
+
+      ln -s "$out/lib/grok-bot/grok-bot" "$out/bin/grok-bot"
+
+      runHook postInstall
+    '';
+
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+        ${lib.optionalString (
+          commandLineArgs != ""
+        ) "--append-flags ${lib.escapeShellArg commandLineArgs}"}
+      )
+    '';
+
+    doInstallCheck = true;
+
+    installCheckPhase = ''
+      runHook preInstallCheck
+      test -x "$out/bin/grok-bot"
+      grep -Fqx "Exec=$out/bin/grok-bot -- %U" "$out/share/applications/grok-bot.desktop"
+      test -f "$out/share/icons/hicolor/512x512/apps/grok-bot.png"
+      runHook postInstallCheck
+    '';
+  };
+
+  darwin = stdenvNoCC.mkDerivation {
+    pname = "grok-bot";
+    inherit
+      version
+      src
+      meta
+      passthru
+      ;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [
+      undmg
+      makeWrapper
+    ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications" "$out/bin"
+      cp -R "Grok Bot.app" "$out/Applications/"
+      makeWrapper "$out/Applications/Grok Bot.app/Contents/MacOS/Grok Bot" "$out/bin/grok-bot"
+
+      runHook postInstall
+    '';
+
+    # The app is notarized. Rewriting it invalidates the signature.
+    dontFixup = true;
+  };
+in
+if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/by-name/gr/grok-bot/update.sh b/pkgs/by-name/gr/grok-bot/update.sh
new file mode 100755
index 000000000000..ecbec2b03ae1
--- /dev/null
+++ b/pkgs/by-name/gr/grok-bot/update.sh
@@ -0,0 +1,58 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+feed() {
+  curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/${1}/sand"
+}
+
+linux_meta="$(feed linux-x64)"
+version="$(jq -r '.version' <<<"$linux_meta")"
+commit_sha="$(jq -r '.commitSha' <<<"$linux_meta")"
+
+current_version="$(nix-instantiate --eval --raw -A grok-bot.version)"
+current_commit="$(nix-instantiate --eval --raw -A grok-bot.commitSha)"
+
+if [[ "$current_version" == "$version" && "$current_commit" == "$commit_sha" ]]; then
+  echo "package is up-to-date: ${version} (${commit_sha})"
+  exit 0
+fi
+
+if [[ "$current_commit" != "$commit_sha" ]]; then
+  nix_file="$(nix-instantiate --eval --raw -A grok-bot.meta.position | sed -E 's/:[0-9]+$//')"
+  grep -q -F "$current_commit" "$nix_file"
+  sed -i "s|${current_commit}|${commit_sha}|" "$nix_file"
+fi
+
+systems=(
+  "x86_64-linux|linux-x64|debUrl|https://downloads.cursor.com/grokbot/stable/${commit_sha}/linux/x64/grok-bot_${version}_amd64.deb"
+  "aarch64-linux|linux-arm64|debUrl|https://downloads.cursor.com/grokbot/stable/${commit_sha}/linux/arm64/grok-bot_${version}_arm64.deb"
+  "aarch64-darwin|darwin-arm64|downloadUrl|https://downloads.cursor.com/grokbot/stable/darwin-arm64/${version}/Grok_Bot_${version}.dmg"
+)
+
+for entry in "${systems[@]}"; do
+  IFS='|' read -r system platform field url <<<"$entry"
+  meta="$(feed "$platform")"
+  got_version="$(jq -r '.version' <<<"$meta")"
+  got_commit="$(jq -r '.commitSha' <<<"$meta")"
+  got_url="$(jq -r ".${field}" <<<"$meta")"
+
+  if [[ "$got_version" != "$version" || "$got_commit" != "$commit_sha" ]]; then
+    echo "release feed mismatch for ${system}: ${got_version} ${got_commit}" >&2
+    exit 1
+  fi
+  if [[ "$got_url" != "$url" ]]; then
+    echo "unexpected ${system} url: ${got_url}" >&2
+    echo "expected: ${url}" >&2
+    exit 1
+  fi
+
+  hash="$(
+    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(
+      nix-prefetch-url "$url"
+    )"
+  )"
+
+  update-source-version grok-bot "$version" "$hash" --system="$system" --ignore-same-version
+done
