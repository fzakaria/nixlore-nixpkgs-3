From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] banana-accounting: drop
Date: Sat, 02 Jan 2027 12:01:06 +0000
Message-ID: <604393.c8306341821@nixpkgs.nixlore.dev>
In-Reply-To: <604393@nixpkgs.nixlore.dev>
References: <604393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604393#issuecomment-8306341821
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use Banana Accounting myself, so I don't object to removing it from Nixpkgs. If you rely on it, here's a standalone derivation you can keep in your own Nix config. It packages [10.2.16 (build 26308)], the current stable release.

Save the file below as `banana-accounting.nix` and add `(pkgs.callPackage ./banana-accounting.nix { })` to your pkgs list

Linux uses [Banana.ch's Snap revision 77] (without requiring `snapd`)

The [macOS DMG] is hash pinned, but the vendor reuses its download URL. If you want to keep this exact build, save a copy of `bananaplus-setup.dmg` (or use same wayback machine method). You can restore it to the Nix store with `nix-store --add-fixed sha256 ./bananaplus-setup.dmg`

banana-accounting.nix
```nix
{
  lib,
  pkgs,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  squashfsTools,
  undmg,
  common-updater-scripts,
  coreutils,
  curl,
  e2fsprogs,
  fontconfig,
  freetype,
  gmp,
  jq,
  libglvnd,
  libgpg-error,
  libplist,
  libpng,
  libx11,
  libxcb,
  nix,
  openssl,
  writeShellApplication,
  xkeyboard-config,
  zlib,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "banana-accounting";
  version = "10.2.16";

  src =
    if stdenv.hostPlatform.isDarwin then
      finalAttrs.passthru.sources.darwin
    else
      finalAttrs.passthru.sources.linux;

  sourceRoot = if stdenv.hostPlatform.isDarwin then "." else "squashfs-root";
  strictDeps = true;
  dontConfigure = true;
  dontBuild = true;
  dontStrip = true;
  # Keep the vendor's signed macOS app bundle intact
  dontFixup = stdenv.hostPlatform.isDarwin;

  nativeBuildInputs =
    lib.optionals stdenv.hostPlatform.isLinux [
      autoPatchelfHook
      makeWrapper
      squashfsTools
    ]
    ++ lib.optional stdenv.hostPlatform.isDarwin undmg;

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    e2fsprogs
    fontconfig
    freetype
    gmp
    libglvnd
    libgpg-error
    libpng
    libx11
    libxcb
    stdenv.cc.cc.lib
    zlib
  ];

  unpackPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
    runHook preUnpack
    unsquashfs -processors "$NIX_BUILD_CORES" -no-progress \
      -exclude-list usr/lib64 usr/lib/x86_64-linux-gnu \
        usr/lib/libssl.so usr/lib/libcrypto.so usr/lib/libcrypto.so.3 \; \
      "$src" usr bananaplus.desktop
    runHook postUnpack
  '';

  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
    bundleLib="$out/opt/${finalAttrs.pname}/usr/lib"
    addAutoPatchelfSearchPath "$bundleLib"
    # Qt loads OpenSSL dynamically; autoPatchelf cannot infer this path
    appendRunpaths+=("$bundleLib" "${lib.getLib openssl}/lib")
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/bin"
  ''
  + (
    if stdenv.hostPlatform.isDarwin then
      ''
        mkdir -p "$out/Applications"
        mv BananaPlus.app "$out/Applications/"
        ln -s "$out/Applications/BananaPlus.app/Contents/MacOS/BananaPlus" "$out/bin/bananaplus"
      ''
    else
      ''
        mkdir -p "$out/opt/${finalAttrs.pname}" "$out/share"
        mv usr "$out/opt/${finalAttrs.pname}/"
        bundle="$out/opt/${finalAttrs.pname}/usr"

        makeWrapper "$bundle/bin/bananaplus" "$out/bin/bananaplus" \
          --unset QT_PLUGIN_PATH \
          --set-default XKB_CONFIG_ROOT ${xkeyboard-config}/share/X11/xkb

        substituteInPlace bananaplus.desktop \
          --replace-fail 'Name=bananaplus' 'Name=Banana Accounting+' \
          --replace-fail 'Exec=bananaplus' 'Exec=bananaplus %f' \
          --replace-fail 'Icon={$SNAP}/usr/share/icons/hicolor/scalable/apps/bananaplus.svg' 'Icon=bananaplus'
        install -Dm644 bananaplus.desktop "$out/share/applications/bananaplus.desktop"
        ln -s "$bundle/share/icons" "$out/share/"
        install -Dm644 "$bundle/share/mime-ac2.xml" "$out/share/mime/packages/bananaplus.xml"
      ''
  )
  + ''
    runHook postInstall
  '';

  passthru = {
    sources = {
      darwin = fetchurl {
        url = "https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus-setup.dmg";
        hash = "sha256-BZqhU+sZwmz+o3ydG0ORtV4mjthG9/6mk9rhgy7O180=";
      };
      linux = fetchurl {
        url = "https://api.snapcraft.io/api/v1/snaps/download/goVIljN99NUvPM15NBNzpPcJJuaKTzXx_77.snap";
        hash = "sha256-75XA+A45Yq+DvrqGAgu7wnv3r+BSacKOc0U4KTtsISc=";
      };
    };

    updateScript = lib.getExe finalAttrs.passthru.updater;
    updater = writeShellApplication {
      name = "${finalAttrs.pname}-update";
      meta.mainProgram = "${finalAttrs.pname}-update";
      runtimeInputs = [
        common-updater-scripts
        coreutils
        curl
        jq
        libplist
        nix
        undmg
      ];
      runtimeEnv.BANANA_NIXPKGS = toString pkgs.path;
      text = ''
        packageFile=$(realpath -e "''${1:-pkgs/by-name/ba/banana-accounting/package.nix}")
        scratch=$(mktemp -d "''${packageFile%/*}/.banana-update.XXXXXX")
        trap 'rm -rf "$scratch"' EXIT
        cd "$scratch"
        cp -p "$packageFile" package.nix

        cat > default.nix <<'EOF'
        {
          banana-accounting = (import (builtins.toPath (builtins.getEnv "BANANA_NIXPKGS")) {
            config.allowUnfree = true;
          }).callPackage ./package.nix { };
        }
        EOF

        current=$(nix-instantiate --eval --strict --json --expr '
          with (import ./.).banana-accounting;
          [ version (builtins.head sources.linux.drvAttrs.urls) (builtins.head sources.darwin.drvAttrs.urls) ]
        ')
        IFS=$'\t' read -r oldVersion oldSnapUrl dmgUrl < <(jq -er '@tsv' <<< "$current")

        release=$(curl -fsSL -H 'Snap-Device-Series: 16' \
          https://api.snapcraft.io/v2/snaps/info/banana-accounting-plus | jq -er '
            .["channel-map"][]
            | select(.channel.track == "latest" and .channel.risk == "stable" and .channel.architecture == "amd64")
            | [.version, .download.url] | @tsv
          ')
        IFS=$'\t' read -r releaseVersion snapUrl <<< "$release"

        if [[ "$snapUrl" == "$oldSnapUrl" ]]; then
          printf 'Already on Linux stable build %s\n' "$releaseVersion"
          exit 0
        fi

        if [[ ! "$releaseVersion" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
          printf 'Unexpected stable version: %s\n' "$releaseVersion" >&2
          exit 1
        fi
        version=''${releaseVersion%.*}
        build=''${releaseVersion##*.}

        curl -fsSL "$dmgUrl" -o bananaplus-setup.dmg
        undmg bananaplus-setup.dmg >/dev/null
        macBuild=$(plistutil -i BananaPlus.app/Contents/Info.plist -f json -o - | jq -er '.CFBundleVersion')
        if [[ "$macBuild" != "$build" ]]; then
          printf 'Linux stable build %s does not match the macOS download (%s)\n' "$build" "$macBuild" >&2
          exit 1
        fi

        dmgHash=$(nix --extra-experimental-features nix-command hash file bananaplus-setup.dmg)
        snapHash=$(nix --extra-experimental-features nix-command store prefetch-file --json "$snapUrl" | jq -er '.hash')

        update-source-version banana-accounting "$oldVersion" "$dmgHash" \
          --source-key=sources.darwin --file=package.nix --ignore-same-version
        update-source-version banana-accounting "$version" "$snapHash" "$snapUrl" \
          --source-key=sources.linux --file=package.nix --ignore-same-version
        mv package.nix "$packageFile"
      '';
    };
  };

  meta = {
    description = "Accounting software for small companies, associations, and individuals";
    homepage = "https://www.banana.ch";
    changelog = "https://www.banana.ch/en/node/11255";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
    maintainers = with lib.maintainers; [ jacg ];
    mainProgram = "bananaplus";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
```
[10.2.16 (build 26308)]: https://www.banana.ch/en/node/11255
[Banana.ch's Snap revision 77]: https://api.snapcraft.io/api/v1/snaps/download/goVIljN99NUvPM15NBNzpPcJJuaKTzXx_77.snap
[macOS DMG]: https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus-setup.dmg
