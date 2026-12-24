From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium-bin: init at 0.23.4.1
Date: Thu, 24 Dec 2026 04:12:35 +0000
Message-ID: <605069.r6490760200@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#pullrequestreview-6490760200
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote my own after being dissatisfied with the current state of the helium packages out there, comparing against the other prebuilt Chromium-based browsers in nixpkgs ([`google-chrome`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/go/google-chrome/package.nix), [`brave`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/applications/networking/browsers/brave/make-brave.nix), [`vivaldi`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/vi/vivaldi/package.nix), [`microsoft-edge`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/mi/microsoft-edge/package.nix)). I left specific comments inline — the biggest issue is that `wrapGAppsHook3` uses `makeBinaryWrapper` by default, so the Wayland env-var expansion in `gappsWrapperArgs` won't actually expand at runtime.

Also two optional nice-to-haves:
- Adding [`passthru.tests.version`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/go/google-chrome/package.nix#L304-L307) (or an `installCheckPhase` running `$out/bin/helium --version`, like [`brave`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/applications/networking/browsers/brave/make-brave.nix#L337-L340)) to catch broken linking/wrapper changes.
- `imputnet/helium-macos` publishes notarized `.dmg` releases for `aarch64-darwin` / `x86_64-darwin` if you want to support Darwin as well (unpacking with `_7zz`, copying with `cp -a`, and setting `dontFixup = true` keeps `codesign --verify --deep --strict` valid).

Here is the package I ended up with, in case any parts of it are useful as a reference:

`default.nix`
```nix
{
  lib,
  stdenv,
  stdenvNoCC,
  buildPackages,
  fetchurl,
  testers,

  # Linux build tools
  autoPatchelfHook,
  addDriverRunpath,
  runtimeShell,

  # Linux dynamic & runtime libraries
  adwaita-icon-theme,
  alsa-lib,
  at-spi2-atk,
  at-spi2-core,
  atk,
  cairo,
  coreutils,
  cups,
  dbus,
  expat,
  fontconfig,
  freetype,
  gdk-pixbuf,
  glib,
  gsettings-desktop-schemas,
  gtk3,
  gtk4,
  libdrm,
  libexif,
  libgbm,
  libglvnd,
  libkrb5,
  libpulseaudio,
  libuuid,
  libva,
  libx11,
  libxcb,
  libxcomposite,
  libxcursor,
  libxdamage,
  libxext,
  libxfixes,
  libxi,
  libxkbcommon,
  libxrandr,
  libxrender,
  libxscrnsaver,
  libxshmfence,
  libxtst,
  nspr,
  nss,
  pango,
  pciutils,
  pipewire,
  qt6,
  kdePackages,
  snappy,
  speechd-minimal,
  systemdLibs,
  udev,
  vulkan-loader,
  wayland,
  widevine-cdm,
  xdg-utils,
  zlib,

  # Darwin build tools
  _7zz,
  makeBinaryWrapper,

  # Customization options
  commandLineArgs ? "",
  enableWidevine ? false,
  pulseSupport ? stdenv.hostPlatform.isLinux,
  libvaSupport ? stdenv.hostPlatform.isLinux,
  kerberosSupport ? stdenv.hostPlatform.isLinux,
  plasmaSupport ? false,
}:

let
  pname = "helium";
  version = "0.23.4.1";

  sources = {
    x86_64-linux = {
      url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64_linux.tar.xz";
      hash = "sha256-Bez6BMWjKXBGFWr8y3LDli0hCPpG2VZjmeA6dj0/0/o=";
    };
    aarch64-linux = {
      url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-arm64_linux.tar.xz";
      hash = "sha256-OnyFcFCY4c+exTlobpVKfqtKsaY5QC0fG9nlJBC7QQ8=";
    };
    x86_64-darwin = {
      url = "https://github.com/imputnet/helium-macos/releases/download/${version}/helium_${version}_x86_64-macos.dmg";
      hash = "sha256-+CTsztM1C2XffCoh4iWaY0GNz8xAl6ZwjOuZvghkjkE=";
    };
    aarch64-darwin = {
      url = "https://github.com/imputnet/helium-macos/releases/download/${version}/helium_${version}_arm64-macos.dmg";
      hash = "sha256-WM+nPeldCg7oQ2gHl7qpOBm9guM9/0CiZhYvVQ74Uzc=";
    };
  };

  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

  linux =
    let
      deps = [
        alsa-lib
        at-spi2-atk
        at-spi2-core
        atk
        cairo
        cups
        dbus
        expat
        fontconfig
        freetype
        gdk-pixbuf
        glib
        gtk3
        gtk4
        libdrm
        libexif
        libgbm
        libglvnd
        libuuid
        libx11
        libxcb
        libxcomposite
        libxcursor
        libxdamage
        libxext
        libxfixes
        libxi
        libxkbcommon
        libxrandr
        libxrender
        libxscrnsaver
        libxshmfence
        libxtst
        nspr
        nss
        pango
        pciutils # ANGLE dlopens libpci to identify GPUs, including for VA-API device selection.
        pipewire
        qt6.qtbase
        snappy
        speechd-minimal
        systemdLibs
        udev
        vulkan-loader
        wayland
        zlib
      ]
      ++ lib.optional pulseSupport libpulseaudio
      ++ lib.optional libvaSupport libva
      ++ lib.optional kerberosSupport libkrb5
      ++ lib.optionals plasmaSupport [
        # KDE libraries need the libstdc++ they were built with, ahead of any older copy loaded by graphics drivers.
        stdenv.cc.cc.lib
        qt6.qtwayland
        kdePackages.plasma-integration
        kdePackages.breeze
      ];

      rpath = lib.makeLibraryPath deps + ":" + lib.makeSearchPathOutput "lib" "lib64" deps;
    in
    stdenv.mkDerivation (finalAttrs: {
      inherit pname version meta;

      __structuredAttrs = true;
      strictDeps = true;

      src = fetchurl { inherit (source) url hash; };

      dontConfigure = true;
      dontBuild = true;
      dontWrapQtApps = true;
      doInstallCheck = true;

      nativeBuildInputs = [
        autoPatchelfHook
        # Use makeShellWrapper from buildPackages so splicing works with strictDeps and
        # $NIXOS_OZONE_WL / $WAYLAND_DISPLAY expand at launch time.
        (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
      ];

      buildInputs = deps ++ [
        adwaita-icon-theme
        gsettings-desktop-schemas
      ];

      installPhase = ''
        runHook preInstall

        mkdir -p "$out/bin" "$out/lib/helium" "$out/share/applications" "$out/share/icons/hicolor/256x256/apps"
        cp -a ./* "$out/lib/helium/"

        # Drop the unused Qt5 fallback shim; libqt6_shim.so is linked against qt6.qtbase.
        rm -f "$out/lib/helium/libqt5_shim.so"

        substituteInPlace "$out/lib/helium/helium-wrapper" \
          --replace-fail '#!/bin/sh' "#!${runtimeShell}" \
          --replace-fail 'CHROME_WRAPPER' 'WRAPPER' \
          --replace-fail 'CHROME_VERSION_EXTRA="custom"' 'CHROME_VERSION_EXTRA="nix"'

        ln -s "$out/lib/helium/helium-wrapper" "$out/bin/helium"

        # Replace bundled libvulkan.so.1 with the NixOS-patched loader so Vulkan ICDs under
        # /run/opengl-driver are discovered.
        rm -f "$out/lib/helium/libvulkan.so.1"
        ln -s "${lib.getLib vulkan-loader}/lib/libvulkan.so.1" "$out/lib/helium/libvulkan.so.1"

        ${lib.optionalString enableWidevine ''
          ln -s "${widevine-cdm}/share/google/chrome/WidevineCdm" "$out/lib/helium/WidevineCdm"
        ''}

        cp "$out/lib/helium/helium.desktop" "$out/share/applications/helium.desktop"
        substituteInPlace "$out/share/applications/helium.desktop" \
          --replace-fail 'Exec=helium' "Exec=$out/bin/helium"

        ln -s "$out/lib/helium/product_logo_256.png" "$out/share/icons/hicolor/256x256/apps/helium.png"

        runHook postInstall
      '';

      preFixup = ''
        gappsWrapperArgs+=(
          --prefix LD_LIBRARY_PATH : "${rpath}"
          --prefix XDG_DATA_DIRS : "${addDriverRunpath.driverLink}/share"
          --suffix PATH : "${
            lib.makeBinPath [
              xdg-utils
              coreutils
            ]
          }"
          --set CHROME_WRAPPER helium
          # Always put our own qtbase plugins first so a desktop session with a different Qt version
          # cannot make Qt load incompatible platform plugins and abort.
          --prefix QT_PLUGIN_PATH : "${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}"
          ${lib.optionalString plasmaSupport ''
            --prefix QT_PLUGIN_PATH : "${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}"
            --prefix QT_PLUGIN_PATH : "${kdePackages.plasma-integration}/${qt6.qtbase.qtPluginPrefix}"
            --prefix QT_PLUGIN_PATH : "${kdePackages.breeze}/${qt6.qtbase.qtPluginPrefix}"
            --prefix NIXPKGS_QT6_QML_IMPORT_PATH : "${qt6.qtwayland}/${qt6.qtbase.qtQmlPrefix}"
          ''}
          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
          --add-flags "--custom-update-server-url=about:blank"
          --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'"
          ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
        )
      '';

      installCheckPhase = ''
        runHook preInstallCheck
        "$out/bin/helium" --version
        runHook postInstallCheck
      '';

      passthru = mkPassthru finalAttrs;
    });

  darwin = stdenvNoCC.mkDerivation (finalAttrs: {
    inherit pname version meta;

    __structuredAttrs = true;
    strictDeps = true;

    src = fetchurl { inherit (source) url hash; };

    # Keep the upstream notarized app bundle untouched so its Apple code signature stays valid.
    dontPatch = true;
    dontConfigure = true;
    dontBuild = true;
    dontFixup = true;

    nativeBuildInputs = [
      _7zz
      makeBinaryWrapper
    ];

    sourceRoot = "Helium";

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/Applications" "$out/bin"
      cp -a "Helium.app" "$out/Applications/Helium.app"

      makeBinaryWrapper "$out/Applications/Helium.app/Contents/MacOS/Helium" "$out/bin/helium" \
        --add-flags "--custom-update-server-url=about:blank" \
        --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'" \
        ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}

      runHook postInstall
    '';

    passthru = mkPassthru finalAttrs;
  });

  mkPassthru = finalAttrs: {
    updateScript = ./update.sh;
    tests.version = testers.testVersion {
      package = finalAttrs.finalPackage;
    };
  };

  meta = {
    description = "Private, fast, and honest web browser based on Chromium";
    homepage = "https://helium.computer/";
    license =
      if enableWidevine && stdenv.hostPlatform.isLinux then
        lib.licenses.unfree
      else
        lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ wini ];
    platforms = builtins.attrNames sources;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    mainProgram = "helium";
    mainDarwinApp = "Helium.app";
  };
in
if stdenv.hostPlatform.isDarwin then
  darwin
else if stdenv.hostPlatform.isLinux then
  linux
else
  throw "Unsupported platform ${stdenv.hostPlatform.system}"
```
`update.sh`
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl gnused jq nix
# shellcheck shell=bash

set -euo pipefail

pkg_file="pkgs/helium/default.nix"
if [ ! -f "$pkg_file" ]; then
  pkg_file="pkgs/by-name/he/helium-bin/package.nix"
fi

current_version="${UPDATE_NIX_OLD_VERSION:-$(sed -nE 's/^[[:space:]]*version = "([^"]+)";/\1/p' "$pkg_file" | head -n1)}"

linux_version=$(curl -fsSL "https://api.github.com/repos/imputnet/helium-linux/releases/latest" | jq -r .tag_name)
macos_version=$(curl -fsSL "https://api.github.com/repos/imputnet/helium-macos/releases/latest" | jq -r .tag_name)

if [ "$linux_version" != "$macos_version" ]; then
  echo "Release versions differ (linux: $linux_version, macos: $macos_version); skipping update." >&2
  exit 1
fi

if [ "$linux_version" = "$current_version" ]; then
  exit 0
fi

declare -A urls=(
  [x86_64-linux]="https://github.com/imputnet/helium-linux/releases/download/$linux_version/helium-$linux_version-x86_64_linux.tar.xz"
  [aarch64-linux]="https://github.com/imputnet/helium-linux/releases/download/$linux_version/helium-$linux_version-arm64_linux.tar.xz"
  [x86_64-darwin]="https://github.com/imputnet/helium-macos/releases/download/$linux_version/helium_${linux_version}_x86_64-macos.dmg"
  [aarch64-darwin]="https://github.com/imputnet/helium-macos/releases/download/$linux_version/helium_${linux_version}_arm64-macos.dmg"
)

sed -i -E "s|^([[:space:]]*version = \")[^\"]+(\";)|\1$linux_version\2|" "$pkg_file"

for system in x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin; do
  new_hash=$(nix store prefetch-file --json "${urls[$system]}" | jq -r .hash)
  sed -i -E "/^[[:space:]]*$system = \{/,/^[[:space:]]*\};/ s|([[:space:]]*hash = \")[^\"]+(\";)|\1$new_hash\2|" "$pkg_file"
done
```
