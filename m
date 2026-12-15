From: =?utf-8?q?Dobri=C8=99an_Rare=C8=99_Florin?= <rares.dobrisan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jlcone: init at 1.0.74
Date: Tue, 15 Dec 2026 15:44:54 +0000
Message-ID: <602821.patch.dbddb859fc7f@nixpkgs.nixlore.dev>
In-Reply-To: <602821@nixpkgs.nixlore.dev>
References: <602821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602821/commits/dbddb859fc7f17b9c03ed73916b1cde7ad2e682d
X-GitHub-Login: The-Bober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
Claude-Session: https://claude.ai/code/session_01JW3wh5LsBKurmdWyZuHrQv
---
 pkgs/by-name/jl/jlcone/package.nix | 139 +++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/jl/jlcone/package.nix

diff --git a/pkgs/by-name/jl/jlcone/package.nix b/pkgs/by-name/jl/jlcone/package.nix
new file mode 100644
index 000000000000..7aeae4b858e4
--- /dev/null
+++ b/pkgs/by-name/jl/jlcone/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gtk3,
+  libdrm,
+  libgbm,
+  libglvnd,
+  libnotify,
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
+  libxscrnsaver,
+  libxtst,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  xdg-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jlcone";
+  version = "1.0.74";
+
+  src = fetchurl {
+    url = "https://rs.jlcpcb.com/static/APP/app_version/jlcone-${finalAttrs.version}.deb";
+    hash = "sha256-0heMl6KVhGYOc0cQv4QPLBOcmHVBvOIQtcDOVxBoO3o=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook3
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
+    gtk3
+    libdrm
+    libgbm
+    libnotify
+    libsecret
+    libuuid
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    libxscrnsaver
+    libxtst
+    nspr
+    nss
+    pango
+    stdenv.cc.cc.lib
+  ];
+
+  runtimeDependencies = [
+    (lib.getLib systemd)
+    libnotify
+    libsecret
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x $src .
+    runHook postUnpack
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # wrapGAppsHook3 wraps manually below to add extra flags
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt $out/share
+    cp -r opt/JLCONE $out/opt/JLCONE
+    cp -r usr/share/icons $out/share/icons
+
+    # The setuid sandbox helper cannot work from the Nix store
+    rm -f $out/opt/JLCONE/chrome-sandbox
+
+    install -Dm644 usr/share/applications/jlcone.desktop \
+      $out/share/applications/jlcone.desktop
+    substituteInPlace $out/share/applications/jlcone.desktop \
+      --replace-fail "Exec=/opt/JLCONE/jlcone" "Exec=jlcone"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper $out/opt/JLCONE/jlcone $out/bin/jlcone \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+  '';
+
+  meta = {
+    description = "JLCPCB desktop client for ordering PCBs, uploading Gerbers and tracking orders";
+    homepage = "https://jlcone.com/download";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ the-bober ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "jlcone";
+  };
+})
