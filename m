From: =?utf-8?q?Thorsten_Ro=C3=9Fner?= <thorsten.rossner@axiq.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ondesk: init at 0.6.0
Date: Fri, 18 Dec 2026 17:27:50 +0000
Message-ID: <604314.patch.121601fa8294@nixpkgs.nixlore.dev>
In-Reply-To: <604314@nixpkgs.nixlore.dev>
References: <604314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604314/commits/121601fa82947f4ee83919561c4a5cde5a152484
X-GitHub-Login: thorsten-at-axiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/on/ondesk/package.nix | 148 +++++++++++++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 pkgs/by-name/on/ondesk/package.nix

diff --git a/pkgs/by-name/on/ondesk/package.nix b/pkgs/by-name/on/ondesk/package.nix
new file mode 100644
index 000000000000..5500797bd504
--- /dev/null
+++ b/pkgs/by-name/on/ondesk/package.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  makeWrapper,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  glib,
+  gtk3,
+  libappindicator,
+  libdrm,
+  libgbm,
+  libGL,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libuuid,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  libxshmfence,
+  nspr,
+  nss,
+  pango,
+  pipewire,
+  systemd,
+  xdg-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ondesk";
+  version = "0.6.0";
+
+  # The loader only: Electron and the loader's app.asar. At run time the loader fetches the signed
+  # onDesk releases matching the user's openDesk instance into ~/.config/onDesk and verifies them.
+  src = fetchurl {
+    url = "https://gitlab.axiq.eu/dev/products/ondesk/ondesk-app/-/releases/loader-v${finalAttrs.version}/downloads/onDesk-${finalAttrs.version}-amd64.deb";
+    hash = "sha256-OtiT5HuzKHP/3tGuTvbAW68Jp8CXLrk2OjiO8m+wf88=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gtk3
+    libdrm
+    libgbm
+    libuuid
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    libxshmfence
+    nspr
+    nss
+    pango
+  ];
+
+  # dlopen()ed by Electron at run time.
+  runtimeDependencies = [
+    libGL
+    libappindicator
+    libnotify
+    libpulseaudio
+    libsecret
+    pipewire
+    (lib.getLib systemd)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    cp -r opt $out/opt
+    cp -r usr/share/icons $out/share/icons
+    install -Dm644 usr/share/applications/ondesk.desktop $out/share/applications/ondesk.desktop
+    rm -f $out/opt/onDesk/resources/apparmor-profile
+
+    substituteInPlace $out/share/applications/ondesk.desktop \
+      --replace-fail "Exec=/opt/onDesk/ondesk" "Exec=ondesk"
+
+    makeWrapper $out/opt/onDesk/ondesk $out/bin/ondesk \
+      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeShellScript "update-ondesk" ''
+    set -euo pipefail
+    PATH=${
+      lib.makeBinPath [
+        curl
+        jq
+        common-updater-scripts
+      ]
+    }:$PATH
+    version=$(curl -sfL "https://gitlab.axiq.eu/api/v4/projects/dev%2Fproducts%2Fondesk%2Fondesk-app/releases?per_page=100" \
+      | jq -r '[.[].tag_name | select(test("^loader-v[0-9]+\\.[0-9]+\\.[0-9]+$")) | ltrimstr("loader-v")]
+               | sort_by(split(".") | map(tonumber)) | last')
+    update-source-version ondesk "$version"
+  '';
+
+  meta = {
+    description = "Desktop client for openDesk";
+    homepage = "https://gitlab.axiq.eu/dev/products/ondesk/ondesk-app";
+    changelog = "https://gitlab.axiq.eu/dev/products/ondesk/ondesk-app/-/blob/main/app/LOADER-CHANGELOG.md";
+    license = lib.licenses.eupl12;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ thorsten-at-axiq ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ondesk";
+  };
+})
