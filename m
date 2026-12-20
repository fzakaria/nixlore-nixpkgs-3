From: "qtnihyaku" <362062771+ippyaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] helium-bin: init at 0.23.4.1
Date: Sun, 20 Dec 2026 13:54:38 +0000
Message-ID: <605069.patch.3e90a6413846@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069/commits/3e90a64138466751906559d8d6476c1f9e1ed94a
X-GitHub-Login: ippyaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135438.BmF29YdbEDcv1pLUTvXqQSSbQOZowc1CrXAo9jS59Jw@z>

---
 pkgs/by-name/he/helium-bin/package.nix | 121 +++++++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/he/helium-bin/package.nix

diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
new file mode 100644
index 000000000000..d45eb9f4c140
--- /dev/null
+++ b/pkgs/by-name/he/helium-bin/package.nix
@@ -0,0 +1,121 @@
+{
+  nix-update-script,
+  qt6,
+  libglvnd,
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  glib,
+  nss,
+  nspr,
+  at-spi2-atk,
+  at-spi2-core,
+  dbus,
+  cups,
+  expat,
+  libxkbcommon,
+  alsa-lib,
+  mesa,
+  cairo,
+  pango,
+  systemd,
+  libxcb,
+  libx11,
+  libxext,
+  libxcomposite,
+  libxdamage,
+  libxfixes,
+  libxrandr,
+}:
+
+let
+  pname = "helium-bin";
+  version = "0.23.4.1";
+
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64_linux.tar.xz";
+      hash = "sha256-Bez6BMWjKXBGFWr8y3LDli0hCPpG2VZjmeA6dj0/0/o=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-arm64_linux.tar.xz";
+      hash = "sha256-OnyFcFCY4c+exTlobpVKfqtKsaY5QC0fG9nlJBC7QQ8=";
+    };
+  };
+
+in
+stdenv.mkDerivation {
+  inherit pname version;
+  dontWrapQtApps = true;
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    qt6.qtbase
+    nss
+    nspr
+    at-spi2-atk
+    at-spi2-core
+    dbus
+    cups
+    expat
+    libxkbcommon
+    alsa-lib
+    mesa
+    cairo
+    pango
+    systemd
+    libxcb
+    libx11
+    libxext
+    libxcomposite
+    libxdamage
+    libxfixes
+    libxrandr
+  ];
+
+  installPhase = ''
+      mkdir -p $out/bin $out/lib/helium-bin $out/share/applications $out/share/icons/hicolor/256x256/apps
+
+      cp -r ./* $out/lib/helium-bin/
+      rm $out/lib/helium-bin/libqt5_shim.so
+      ln -s $out/lib/helium-bin/helium-wrapper $out/bin/helium
+      substituteInPlace $out/lib/helium-bin/helium-wrapper \
+    --replace-fail 'export CHROME_VERSION_EXTRA="custom"' 'export CHROME_VERSION_EXTRA="NixOS"'
+
+
+      cp helium.desktop $out/share/applications/
+      cp product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png
+  '';
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Privacy-first browser without distractions";
+    homepage = "https://helium.computer/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ippyaku ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "helium";
+
+  };
+}
