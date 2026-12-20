From: "qtnihyaku" <362062771+ippyaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] helium-bin: apply review feedback
Date: Sun, 20 Dec 2026 13:54:42 +0000
Message-ID: <605069.patch.520730a80eee@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069/commits/520730a80eee11a874a22862f3a4591f755e8679
X-GitHub-Login: ippyaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135442.pi-or-Y-h5S6JwQkQoUXnOxc0JAFk7zTvpscNPy7jY0@z>

---
 pkgs/by-name/he/helium-bin/package.nix | 259 ++++++++++++++++++-------
 pkgs/by-name/he/helium-bin/update.sh   |  27 +++
 2 files changed, 221 insertions(+), 65 deletions(-)
 create mode 100755 pkgs/by-name/he/helium-bin/update.sh

diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
index bac4831630cb..ea1dc541ddc9 100644
--- a/pkgs/by-name/he/helium-bin/package.nix
+++ b/pkgs/by-name/he/helium-bin/package.nix
@@ -1,33 +1,73 @@
 {
-  nix-update-script,
-  qt6,
-  libglvnd,
   lib,
   stdenv,
+  buildPackages,
   fetchurl,
+  testers,
   autoPatchelfHook,
-  wrapGAppsHook3,
-  glib,
-  nss,
-  nspr,
+  addDriverRunpath,
+  adwaita-icon-theme,
+  alsa-lib,
   at-spi2-atk,
   at-spi2-core,
-  dbus,
+  atk,
+  bashNonInteractive,
+  cairo,
+  coreutils,
   cups,
+  dbus,
   expat,
-  libxkbcommon,
-  alsa-lib,
-  mesa,
-  cairo,
-  pango,
-  systemd,
-  libxcb,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gsettings-desktop-schemas,
+  gtk3,
+  gtk4,
+  libdrm,
+  libexif,
+  libgbm,
+  libglvnd,
+  libkrb5,
+  libpulseaudio,
+  libuuid,
+  libva,
   libx11,
-  libxext,
+  libxcb,
   libxcomposite,
+  libxcursor,
   libxdamage,
+  libxext,
   libxfixes,
+  libxi,
+  libxkbcommon,
   libxrandr,
+  libxrender,
+  libxscrnsaver,
+  libxshmfence,
+  libxtst,
+  nspr,
+  nss,
+  pango,
+  pciutils,
+  pipewire,
+  qt6,
+  kdePackages,
+  snappy,
+  speechd-minimal,
+  systemdLibs,
+  udev,
+  vulkan-loader,
+  wayland,
+  widevine-cdm,
+  xdg-utils,
+  zlib,
+  commandLineArgs ? "",
+  enableWidevine ? false,
+  pulseSupport ? stdenv.hostPlatform.isLinux,
+  libvaSupport ? stdenv.hostPlatform.isLinux,
+  kerberosSupport ? stdenv.hostPlatform.isLinux,
+  plasmaSupport ? false,
 }:
 
 let
@@ -45,85 +85,174 @@ let
     };
   };
 
-in
-stdenv.mkDerivation {
-  inherit pname version;
-  dontWrapQtApps = true;
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src =
+  source =
     sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    qt6.qtbase
-    nss
-    nspr
+  deps = [
+    alsa-lib
     at-spi2-atk
     at-spi2-core
-    dbus
+    atk
+    cairo
     cups
+    dbus
     expat
-    libxkbcommon
-    alsa-lib
-    mesa
-    cairo
-    pango
-    systemd
-    libxcb
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    gtk4
+    libdrm
+    libexif
+    libgbm
+    libglvnd
+    libuuid
     libx11
-    libxext
+    libxcb
     libxcomposite
+    libxcursor
     libxdamage
+    libxext
     libxfixes
+    libxi
+    libxkbcommon
     libxrandr
+    libxrender
+    libxscrnsaver
+    libxshmfence
+    libxtst
+    nspr
+    nss
+    pango
+    pciutils
+    pipewire
+    qt6.qtbase
+    snappy
+    speechd-minimal
+    systemdLibs
+    udev
+    vulkan-loader
+    wayland
+    zlib
+  ]
+  ++ lib.optional pulseSupport libpulseaudio
+  ++ lib.optional libvaSupport libva
+  ++ lib.optional kerberosSupport libkrb5
+  ++ lib.optionals plasmaSupport [
+    stdenv.cc.cc.lib
+    qt6.qtwayland
+    kdePackages.plasma-integration
+    kdePackages.breeze
+  ];
+
+  rpath = lib.makeLibraryPath deps + ":" + lib.makeSearchPathOutput "lib" "lib64" deps;
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = source;
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapQtApps = true;
+  doInstallCheck = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
+  ];
+
+  buildInputs = deps ++ [
+    adwaita-icon-theme
+    bashNonInteractive
+    gsettings-desktop-schemas
   ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin $out/lib/helium-bin $out/share/applications $out/share/icons/hicolor/256x256/apps
 
-    cp -r ./* $out/lib/helium-bin/
-    rm -f $out/lib/helium-bin/libqt5_shim.so
-    ln -s $out/lib/helium-bin/helium-wrapper $out/bin/helium
-    substituteInPlace $out/lib/helium-bin/helium-wrapper \
+    mkdir -p "$out/bin" "$out/lib/helium-bin" "$out/share/applications" "$out/share/icons/hicolor/256x256/apps"
+    cp -a ./* "$out/lib/helium-bin/"
+
+    rm -f "$out/lib/helium-bin/libqt5_shim.so"
+
+    substituteInPlace "$out/lib/helium-bin/helium-wrapper" \
+      --replace-fail 'CHROME_WRAPPER' 'WRAPPER' \
       --replace-fail 'export CHROME_VERSION_EXTRA="custom"' 'export CHROME_VERSION_EXTRA="NixOS"'
 
-    cp helium.desktop $out/share/applications/
-    cp product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png
+    ln -s "$out/lib/helium-bin/helium-wrapper" "$out/bin/helium"
+
+    rm -f "$out/lib/helium-bin/libvulkan.so.1"
+    ln -s "${lib.getLib vulkan-loader}/lib/libvulkan.so.1" "$out/lib/helium-bin/libvulkan.so.1"
+
+    ${lib.optionalString enableWidevine ''
+      ln -s "${widevine-cdm}/share/google/chrome/WidevineCdm" "$out/lib/helium-bin/WidevineCdm"
+    ''}
+     cp "$out/lib/helium-bin/helium.desktop" "$out/share/applications/helium.desktop"
+    substituteInPlace "$out/share/applications/helium.desktop" \
+      --replace-fail 'Exec=helium' "Exec=$out/bin/helium"
+
+    ln -s "$out/lib/helium-bin/product_logo_256.png" "$out/share/icons/hicolor/256x256/apps/helium.png"
+
     runHook postInstall
   '';
-
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+      --prefix LD_LIBRARY_PATH : "${rpath}"
+      --prefix XDG_DATA_DIRS : "${addDriverRunpath.driverLink}/share"
+      --suffix PATH : "${
+        lib.makeBinPath [
+          xdg-utils
+          coreutils
+        ]
+      }"
+      --set CHROME_WRAPPER helium
+      --prefix QT_PLUGIN_PATH : "${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}"
+      ${lib.optionalString plasmaSupport ''
+        --prefix QT_PLUGIN_PATH : "${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}"
+        --prefix QT_PLUGIN_PATH : "${kdePackages.plasma-integration}/${qt6.qtbase.qtPluginPrefix}"
+        --prefix QT_PLUGIN_PATH : "${kdePackages.breeze}/${qt6.qtbase.qtPluginPrefix}"
+        --prefix NIXPKGS_QT6_QML_IMPORT_PATH : "${qt6.qtwayland}/${qt6.qtbase.qtQmlPrefix}"
+      ''}
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+      --add-flags "--custom-update-server-url=about:blank"
+      --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'"
+      ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
     )
   '';
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/helium" --version
+    runHook postInstallCheck
+  '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = ./update.sh;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     description = "Privacy-first browser without distractions";
-    homepage = "https://helium.computer/";
+    homepage = "https://helium.computer";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = with lib.licenses; [
-      gpl3Only
-      bsd3
-    ];
+    license =
+      if enableWidevine then
+        lib.licenses.unfree
+      else
+        with lib.licenses;
+        [
+          gpl3Only
+          bsd3
+        ];
     maintainers = with lib.maintainers; [ ippyaku ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = builtins.attrNames sources;
     mainProgram = "helium";
-
   };
-}
+})
diff --git a/pkgs/by-name/he/helium-bin/update.sh b/pkgs/by-name/he/helium-bin/update.sh
new file mode 100755
index 000000000000..511bc1c9a56d
--- /dev/null
+++ b/pkgs/by-name/he/helium-bin/update.sh
@@ -0,0 +1,27 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq nix
+# shellcheck shell=bash
+
+set -euo pipefail
+
+pkg_file="pkgs/by-name/he/helium-bin/package.nix"
+
+current_version="${UPDATE_NIX_OLD_VERSION:-$(sed -nE 's/^[[:space:]]*version = "([^"]+)";/\1/p' "$pkg_file" | head -n1)}"
+
+latest_version=$(curl -fsSL "https://api.github.com/repos/imputnet/helium-linux/releases/latest" | jq -r .tag_name)
+
+if [ "$latest_version" = "$current_version" ]; then
+  exit 0
+fi
+
+declare -A urls=(
+  [x86_64-linux]="https://github.com/imputnet/helium-linux/releases/download/$latest_version/helium-$latest_version-x86_64_linux.tar.xz"
+  [aarch64-linux]="https://github.com/imputnet/helium-linux/releases/download/$latest_version/helium-$latest_version-arm64_linux.tar.xz"
+)
+
+sed -i -E "s|^([[:space:]]*version = \")[^\"]+(\";)|\1$latest_version\2|" "$pkg_file"
+
+for system in x86_64-linux aarch64-linux; do
+  new_hash=$(nix store prefetch-file --json "${urls[$system]}" | jq -r .hash)
+  sed -i -E "/^[[:space:]]*$system = fetchurl \{/,/^[[:space:]]*\};/ s|([[:space:]]*hash = \")[^\"]+(\";)|\1$new_hash\2|" "$pkg_file"
+done
