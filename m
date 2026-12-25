From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binance: init at 2.6.1
Date: Fri, 25 Dec 2026 03:05:59 +0000
Message-ID: <604289.c8054213189@nixpkgs.nixlore.dev>
In-Reply-To: <604289@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289#issuecomment-8054213189
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225030559.0odWSzNCsaYTbHHGMIZqfllljTFSl7_Pg15gl6XN384@z>

Switched the package to nixpkgs' `electron` instead of bundling Electron 42, and addressed the remaining review points.

Click to expand code
```nix
{
  lib,
  stdenv,
  autoPatchelfHook,
  common-updater-scripts,
  curl,
  dpkg,
  electron,
  fetchurl,
  glib,
  gnused,
  libdbusmenu,
  libsecret,
  makeWrapper,
  procps,
  writeShellApplication,
  xdg-utils,
  commandLineArgs ? "",
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "binance";
  version = "2.6.1";

  src = fetchurl {
    url = "https://download.binance.com/desktop/linux/production/binance-${finalAttrs.version}-amd64-linux.deb";
    hash = "sha256-dYDJBKSGe4QPS9xDu+R/IDoUiJPpaaF0XhGjLM4ctK0=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = [
    glib
    libsecret
    stdenv.cc.cc.lib
  ];

  strictDeps = true;
  __structuredAttrs = true;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/lib/binance/resources" "$out/share"
    cp -r opt/Binance/resources/app.asar "$out/lib/binance/resources/"
    cp -r opt/Binance/resources/app.asar.unpacked "$out/lib/binance/resources/"
    cp -r usr/share/* "$out/share/"

    substituteInPlace "$out/share/applications/binance.desktop" \
      --replace-fail "/opt/Binance/binance" "$out/bin/binance"

    runHook postInstall
  '';

  postFixup = ''
    makeWrapper ${lib.getExe electron} "$out/bin/binance" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libdbusmenu ]}" \
      --suffix PATH : "${
        lib.makeBinPath [
          procps
          xdg-utils
        ]
      }" \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
      --add-flags ${lib.escapeShellArg commandLineArgs} \
      --add-flags "$out/lib/binance/resources/app.asar" \
      --set-default ELECTRON_FORCE_IS_PACKAGED 1
  '';

  passthru.updateScript = lib.getExe (writeShellApplication {
    name = "update-binance";

    runtimeInputs = [
      curl
      gnused
      common-updater-scripts
    ];

    text = ''
      set -euo pipefail

      yml="$(curl -fsSL "https://ftp.binance.com/electron-desktop/linux/production/latest-linux.yml")"
      version="$(sed -n '/^version:/{s/^version:[[:space:]]*//;s/[[:space:]]*$//;p;q;}' <<< "$yml")"
      if [[ -z "$version" ]]; then
        echo "Could not determine latest Binance version" >&2
        exit 1
      fi

      update-source-version "''${UPDATE_NIX_ATTR_PATH:-binance}" "$version"
    '';
  });

  meta = {
    description = "Binance desktop application";
    homepage = "https://www.binance.com/";
    mainProgram = "binance";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ Ruixi-rebirth ];
    platforms = [ "x86_64-linux" ];
  };
})

```
Click to expand details
### Move to nixpkgs Electron
- Upstream bundles Electron 42.3.3, which is EOL and no longer supported by nixpkgs. Switched to nixpkgs' unversioned `electron` package (currently Electron 45.8.2) so the package follows the nixpkgs default instead of pinning an older major. Both native modules in `app.asar.unpacked` (`keytar.node` and `desktop-core...node`) use N-API, so they remain ABI-compatible.
- `postFixup` now wraps `${lib.getExe electron}` instead of `$out/lib/binance/binance`, passing `$out/lib/binance/resources/app.asar` as the app entry.
- Removed `wrapGAppsHook3`/`gappsWrapperArgs` and the bundled-Electron-only dependencies/patches (`alsa-lib`, `at-spi2-core`, `gtk3`, `libgbm`, `libglvnd`, `nss`, `libxscrnsaver`, `libxtst`, `libnotify` runtimeDependencies, and `libglvnd` appendRunpaths). The nixpkgs Electron wrapper handles GApps/GTK, and `autoPatchelfHook` now only needs `glib`, `libsecret`, and `stdenv.cc.cc.lib` for the remaining `.node` modules.
- Added `--prefix LD_LIBRARY_PATH` with `libdbusmenu`: Electron dlopens it for the X11 global menu and it is not in Electron's own RUNPATH. `libpulseaudio` and `pipewire` are already in nixpkgs Electron's RUNPATH (verified for `electron-unwrapped-45.8.2`), so they are not duplicated in the wrapper.
- Added `--set-default ELECTRON_FORCE_IS_PACKAGED 1`: Binance uses `app.isPackaged` to locate the unpacked resource root for `resources/bindings/.../desktop-core...node`, `keytar.node`, and workers under `app.asar.unpacked`. Without it, the app takes the dev path or binding download fallback and fails to load the installed native bindings.

### Installation cleanup
- Only install `resources/app.asar`, `resources/app.asar.unpacked`, and `usr/share`. Previously `cp -r opt/Binance/*` copied the entire bundled Electron runtime (binary, `lib*.so`, `chrome-sandbox`, locales, `.pak` files, etc.); now all bundled Electron files are excluded while the app code, native modules, workers, and embedded apps remain.
- Dropped `rm -f app-update.yml package-type`: these files are no longer copied into `$out`, so the built-in updater configuration is absent by construction.
- Dropped `mkdir -p $out/bin`; `makeWrapper` creates the directory. The desktop `Exec` substitution is unchanged.

### PATH helpers / comment cleanup
- Dropped the old `# Used at runtime for periodic resource monitoring` comment: it was placed above both `procps` and `xdg-utils`, but only described `procps`; it would be misleading for `xdg-utils` (used for `xdg-open`/external links). The `procps`/`xdg-utils` PATH suffix behavior is unchanged.

### updateScript
- Kept `lib.getExe (writeShellApplication ...)` so `passthru.updateScript` still resolves to the executable wrapper.
- Added `set -euo pipefail` and an explicit empty-version check; the existing `curl -fsSL` + `sed ...` extraction (with trailing-whitespace trimming and `q`) is kept, so a failed/empty parse exits early instead of calling `update-source-version` with an empty version.
- The `update-source-version` invocation itself is unchanged.
