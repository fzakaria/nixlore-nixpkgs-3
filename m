From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode{,-desktop}: 2.5.1 -> 2.6.4
Date: Thu, 17 Dec 2026 09:36:29 +0000
Message-ID: <603606.patch.bbdcd7136b7b@nixpkgs.nixlore.dev>
In-Reply-To: <603606@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606/commits/bbdcd7136b7bb0c70fd4bbac36cf38223ae26e70
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anomalyco/opencode/compare/v2.5.1...v2.6.4

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.6.4

opencode 2.6.x embeds the new Rune web UI, whose wasm bundle is not built
yet. Pass --skip-web-ui for now, matching upstream's flake, and drop the
removed packages/app and packages/desktop workspace filters.

opencode-desktop was rewritten upstream in Rust/Rune. Replace the
Electron-based derivation with the native desktop package based on
upstream's nix/desktop.nix. Use cargoHash instead of vendoring Cargo.lock,
use nixpkgs' zig_0_17 instead of fetching the Zig tarball, disable the Zig
setup hook phases so cargoBuildHook stays active, and add cctools/xcbuild
on Darwin for Ghostty's xcrun/nmedit step and rewrite its absolute system
tool paths.
---
 pkgs/by-name/op/opencode-desktop/package.nix | 483 ++++++++++++-------
 pkgs/by-name/op/opencode-desktop/update.py   | 127 +++++
 pkgs/by-name/op/opencode/package.nix         |  18 +-
 3 files changed, 442 insertions(+), 186 deletions(-)
 create mode 100755 pkgs/by-name/op/opencode-desktop/update.py

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 9a7d0727263f..5eaaa3ec5ea6 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -1,227 +1,364 @@
 {
-  actool,
-  autoPatchelfHook,
-  bun,
+  alsa-lib,
+  at-spi2-core,
+  cairo,
+  cacert,
+  cctools,
   copyDesktopItems,
-  electron_44,
+  cups,
+  darwin,
+  dbus,
+  fetchurl,
+  fontconfig,
+  git,
   lib,
+  libGL,
+  libdrm,
+  libgbm,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxkbcommon,
+  libxrandr,
   makeBinaryWrapper,
   makeDesktopItem,
-  models-dev,
-  nodejs,
+  nasm,
+  nspr,
+  nss,
   opencode,
-  rcodesign,
+  openssl,
+  pango,
+  patchelf,
+  pkg-config,
+  rustPlatform,
+  sqlite,
   stdenv,
   stdenvNoCC,
-  writableTmpDirAsHomeHook,
+  vulkan-loader,
+  wayland,
+  xcbuild,
+  zig_0_17,
   zstd,
 
   commandLineArgs ? "",
 }:
-
 let
-  electron = electron_44;
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "opencode-desktop";
-  inherit (opencode)
-    version
-    src
-    bunDeps
-    ;
+  # These values are pinned in packages/desktop/crates/terminal/build_support.rs and build.rs.
+  # They are duplicated here because the upstream source is fetched as a fixed-output derivation.
+  ghosttyVersion = "1.4.0-main+83fb956";
+  aroccGithub = "git+https://github.com/Vexu/arocc#d0c8c4d9c55daa7ef6e40cf0f630a5b5e900989b";
 
-  __structuredAttrs = true;
-  strictDeps = true;
+  ghosttyVtTarball = fetchurl {
+    url = "https://tip.files.ghostty.org/83fb95624b0439ee660c2679b43b38c8b63769cd/libghostty-vt-source.tar.gz";
+    hash = "sha256-7Veum5VYHIjyYU6XbB0/FGwC1EOjwmE5IA653m5kXrQ=";
+  };
 
-  # The musl prebuilts ship libc.musl-*.so.1 SONAMEs that autoPatchelfHook can't
-  # resolve on glibc systems. They aren't loaded at runtime on the host libc anyway.
-  autoPatchelfIgnoreMissingDeps = [ "libc.musl-*.so.*" ];
-
-  postPatch =
-    # Relax Bun version check to be a warning instead of an error
-    ''
-      substituteInPlace packages/script/src/index.ts \
-        --replace-fail 'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
-                       'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
-    ''
-    + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-      substituteInPlace packages/desktop/script/utils.ts \
-        --replace-fail 'await $`codesign --force --sign - ''${dest}`' 'true'
-      # postFixup signs with rcodesign; codesign is unavailable in the sandbox.
-      substituteInPlace packages/desktop/electron-builder.config.ts \
-        --replace-fail 'resetAdHocDarwinSignature: true' 'resetAdHocDarwinSignature: false'
-    ''
-    + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
-      substituteInPlace \
-        packages/desktop/src/main/windows/appearance.ts \
-        packages/desktop/src/main/windows/early.ts \
-        packages/desktop/src/main/service/desktop-cli.ts \
-        packages/desktop/src/main/service/sidecar-probe.ts \
-        --replace-fail "process.resourcesPath" "'$out/opt/opencode-desktop/resources'"
-    '';
+  # Pre-fetched Zig global package cache (`p/*.tar.gz`) for libghostty-vt.
+  # Zig 0.17+ writes deterministic tar+gzip archives (mtime=0, mode=0664, sorted POSIX paths).
+  ghosttyVtZigCache = stdenvNoCC.mkDerivation {
+    pname = "ghostty-vt-zig-cache";
+    version = ghosttyVersion;
+    src = ghosttyVtTarball;
 
-  nativeBuildInputs = [
-    bun
-    nodejs # for patchShebangs node_modules
-    makeBinaryWrapper
-    writableTmpDirAsHomeHook
-    zstd
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-    actool
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
-    autoPatchelfHook
-    copyDesktopItems
-  ];
+    nativeBuildInputs = [
+      git
+      cacert
+      zig_0_17
+    ];
 
-  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
-    (lib.getLib stdenv.cc.cc)
-  ];
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
 
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    NODE_OPTIONS = "--max-old-space-size=4096";
-    OPENCODE_CHANNEL = "prod";
-    MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
-    OPENCODE_DISABLE_MODELS_FETCH = true;
-    OPENCODE_VERSION = finalAttrs.version;
-  };
+    dontConfigure = true;
+    dontFixup = true;
 
-  configurePhase = ''
-    runHook preConfigure
-
-    export BUN_INSTALL_CACHE_DIR="$(mktemp -d)"
-    tar --zstd --no-same-owner \
-      -xf "$bunDeps/bun-cache.tar.zst" \
-      -C "$BUN_INSTALL_CACHE_DIR"
-    bun install \
-      --filter './' \
-      --filter './packages/app' \
-      --filter './packages/cli' \
-      --filter './packages/desktop' \
-      --offline \
-      --frozen-lockfile \
-      --ignore-scripts
-    patchShebangs node_modules
-    patchShebangs packages/*/node_modules
-
-    runHook postConfigure
-  '';
+    buildPhase = ''
+      export HOME="$TMPDIR"
+      export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+      export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache"
+      mkdir -p "$ZIG_GLOBAL_CACHE_DIR"
 
-  preBuild = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-    # Patch electron-builder to skip code signing on macOS.
-    # The nix sandbox on public Darwin builders cannot spawn
-    # `security find-identity` — trying gives spawn EPERM.
-    # We patch the compiled JS to make getValidIdentities a no-op.
-    for f in $(find node_modules -path "*/app-builder-lib/out/codeSign/macCodeSign.js" -type f 2>/dev/null); do
-      substituteInPlace "$f" \
-        --replace-fail "async function getValidIdentities" \
-        "async function getValidIdentities() { return []; }; async function getValidIdentities_DISABLED"
-    done
-  '';
+      # Mirror fallback matching crates/terminal/build.rs prefetch_arocc.
+      ${lib.getExe zig_0_17} fetch "${aroccGithub}" || true
 
-  buildPhase = ''
-    runHook preBuild
+      # `--help` runs full `configure` (resolving all eager + lazy dependencies for these flags)
+      # and exits cleanly without compiling object files.
+      ${lib.getExe zig_0_17} build \
+        -Demit-lib-vt=true \
+        -Doptimize=ReleaseFast \
+        -Dsimd=true \
+        -Dtarget=x86_64-linux-gnu.2.31 \
+        -Dcpu=baseline \
+        -Dversion-string=${ghosttyVersion} \
+        -Dapp-runtime=none \
+        -Demit-xcframework=false \
+        -Demit-themes=false \
+        --cache-dir "$TMPDIR/local-cache" \
+        --prefix "$TMPDIR/prefix" \
+        --help >/dev/null
+    '';
 
-    cd packages/desktop
+    installPhase = ''
+      mkdir -p "$out/p"
+      cp "$TMPDIR/zig-cache"/p/*.tar.gz "$out/p/"
+    '';
 
-    # Copy prod icons
-    mkdir -p resources/icons
-    cp -R icons/prod/* resources/icons/
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-uLbaDoikmVKYaTaRSqTss2QFd58h1TyeLYO51twy9AE=";
+  };
 
-    cli_package=$(bun -e 'import { getCurrentCli } from "./script/utils.ts"; console.log(getCurrentCli().package.replace("@opencode/", ""))')
-    mkdir -p "../cli/dist/$cli_package/bin"
-    cp ${lib.getExe opencode} "../cli/dist/$cli_package/bin/opencode"
-    echo '{"version":"${opencode.version}"}' > "../cli/dist/$cli_package/package.json"
+  linuxRuntimeLibs = [
+    alsa-lib
+    dbus
+    fontconfig
+    libGL
+    libx11
+    libxcb
+    libxcursor
+    libxext
+    libxi
+    libxkbcommon
+    libxrandr
+    openssl
+    vulkan-loader
+    wayland
+  ];
 
-    # Build with electron-vite
-    bun run build
+  # Extra shared libraries required by the optional runtime-downloaded CEF browser engine and
+  # Office preview engine. Because both engines are downloaded at runtime as FHS glibc executables,
+  # stock NixOS needs `programs.nix-ld` with
+  # `programs.nix-ld.libraries = pkgs.opencode-desktop.passthru.nixLdLibraries;` to launch them.
+  linuxEngineLibs = [
+    stdenv.cc.cc.lib
+    at-spi2-core
+    cairo
+    cups
+    libdrm
+    libgbm
+    libxcomposite
+    libxdamage
+    libxfixes
+    nspr
+    nss
+    pango
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opencode-desktop";
+  inherit (opencode) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
-    # Package with electron-builder (unpacked directory mode)
-    cp -r ${electron.dist} "$HOME/.electron-dist"
-    chmod -R u+w $HOME/.electron-dist
+  src = opencode.src;
+  sourceRoot = "${opencode.src.name}/packages/desktop";
 
-    npx electron-builder --dir \
-      --config=electron-builder.config.ts \
-      --config.electronDist="$HOME/.electron-dist" \
-      --config.electronVersion=${electron.version} \
-      ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "--config.mac.identity=null"}
+  cargoHash = "sha256-rsctEQaEr2H4wW1eHciJorWE962RkGhBqmwn16axpj0=";
 
-    cd ../..
+  cargoBuildFlags = [
+    "-p"
+    "opencode-desktop"
+  ];
 
-    runHook postBuild
-  '';
+  # packages/desktop has no unit/integration tests by repo policy.
+  doCheck = false;
 
-  desktopItems = lib.optional stdenvNoCC.hostPlatform.isLinux (makeDesktopItem {
+  # Use Zig from PATH via build.rs; the zig setup hook must not replace cargoBuildHook.
+  dontUseZigConfigure = true;
+  dontUseZigBuild = true;
+  dontUseZigCheck = true;
+  dontUseZigInstall = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeBinaryWrapper
+    zig_0_17
+  ]
+  ++ lib.optional stdenv.hostPlatform.isx86_64 nasm
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
+    patchelf
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+    # zig's ghostty-vt step shells out to libtool and xcrun/nmedit.
+    cctools
+    cctools.libtool
+    xcbuild
+  ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux linuxRuntimeLibs;
+
+  desktopItems = lib.optional stdenv.hostPlatform.isLinux (makeDesktopItem {
     name = "ai.opencode.desktop";
     desktopName = "OpenCode";
-    exec = "opencode-desktop %U";
-    icon = "opencode-desktop";
+    exec = "opencode-desktop %u";
+    icon = "ai.opencode.desktop";
     startupWMClass = "ai.opencode.desktop";
     categories = [ "Development" ];
     mimeTypes = [ "x-scheme-handler/opencode" ];
   });
 
-  installPhase =
-    let
-      appDir = if stdenvNoCC.hostPlatform.isAarch64 then "linux-arm64-unpacked" else "linux-unpacked";
-    in
-    lib.concatLines [
-      ''
-        runHook preInstall
-      ''
-      (lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-        mkdir -p $out/Applications $out/bin
-        mv packages/desktop/dist/mac-*/OpenCode.app $out/Applications/OpenCode.app
-        makeWrapper $out/Applications/OpenCode.app/Contents/MacOS/OpenCode $out/bin/opencode-desktop
-      '')
-      (lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
-        mkdir -p $out/opt/opencode-desktop
-        appDir="packages/desktop/dist/${appDir}"
-        [ -d "$appDir" ] || { echo "no electron-builder output dir found: $appDir"; exit 1; }
-        cp -r "$appDir/resources" $out/opt/opencode-desktop/
-
-        for size in 32 64 128; do
-          install -Dm644 \
-            packages/desktop/resources/icons/''${size}x''${size}.png \
-            $out/share/icons/hicolor/''${size}x''${size}/apps/opencode-desktop.png
-        done
-        for size in 30 44 71 89 107 142 150 284 310; do
-          install -Dm644 \
-            packages/desktop/resources/icons/Square''${size}x''${size}Logo.png \
-            $out/share/icons/hicolor/''${size}x''${size}/apps/opencode-desktop.png
+  env = {
+    OPENCODE_RUNE_VERSION = finalAttrs.version;
+    OPENCODE_RUNE_BUILD_CHANNEL = "stable";
+    # Match the bundled CLI's prod channel without moving existing service config or TUI state.
+    OPENCODE_RUNE_SERVICE_FILE = "service-prod.json";
+    # Use thin LTO + 16 CGUs so local Nix builds don't require fat-LTO's ~10+ GB single-rustc RAM.
+    CARGO_PROFILE_RELEASE_LTO = "thin";
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
+    ZIG = lib.getExe zig_0_17;
+  };
+
+  postPatch = ''
+    patchShebangs apps/desktop/scripts scripts
+  '';
+
+  preBuild = ''
+    # vendored git workspace crates are flattened to <name>-<version>, so rune-paint/build.rs
+    # cannot resolve ../rune-render/src/shaders. Stage the WGSL files inside rune-paint's
+    # built-in shaders/ fallback (matching Rune's published .crate layout).
+    vendor_dir="$NIX_BUILD_TOP/$(stripHash "$cargoDeps")"
+    for paint_dir in "$vendor_dir"/source-*/rune-paint-* "$vendor_dir"/rune-paint-*; do
+      [ -d "$paint_dir" ] || continue
+      if [ ! -f "$paint_dir/shaders/clip.wgsl" ]; then
+        tmp_paint="$TMPDIR/$(basename "$paint_dir")"
+        cp -RL "$paint_dir" "$tmp_paint"
+        chmod -R u+w "$tmp_paint"
+        mkdir -p "$tmp_paint/shaders"
+        for render_dir in "$(dirname "$paint_dir")"/rune-render-*; do
+          cp "$render_dir"/src/shaders/*.wgsl "$tmp_paint/shaders/"
         done
+        rm -rf "$paint_dir"
+        mv "$tmp_paint" "$paint_dir"
+      fi
+    done
+
+    mkdir -p "$TMPDIR/ghostty-src" "$TMPDIR/ghostty-vt-cache/zig-pkg-cache/p"
+    tar -xzf ${ghosttyVtTarball} --strip-components=1 -C "$TMPDIR/ghostty-src"
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # The Nix Darwin sandbox does not permit the absolute system paths used by Ghostty's build steps.
+      substituteInPlace "$TMPDIR/ghostty-src/src/build/LibtoolStep.zig" \
+        --replace-fail '/bin/cp ' 'cp ' \
+        --replace-fail '/usr/bin/ranlib ' 'ranlib '
+      substituteInPlace "$TMPDIR/ghostty-src/src/build/GhosttyLibVt.zig" \
+        --replace-fail '"/bin/ln"' '"ln"'
+      substituteInPlace "$TMPDIR/ghostty-src/pkg/apple-sdk/native_link.zig" \
+        --replace-fail '/usr/bin/xcrun' 'xcrun'
+    ''}
+    cp ${ghosttyVtZigCache}/p/*.tar.gz "$TMPDIR/ghostty-vt-cache/zig-pkg-cache/p/"
+    chmod -R u+w "$TMPDIR/ghostty-src" "$TMPDIR/ghostty-vt-cache"
+    export GHOSTTY_SOURCE_DIR="$TMPDIR/ghostty-src"
+    export GHOSTTY_VT_CACHE_DIR="$TMPDIR/ghostty-vt-cache"
+  '';
 
-        makeWrapper ${lib.getExe electron} $out/bin/opencode-desktop \
-          --inherit-argv0 \
-          --set ELECTRON_FORCE_IS_PACKAGED 1 \
-          --add-flags $out/opt/opencode-desktop/resources/app.asar \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-          --add-flags ${lib.escapeShellArg commandLineArgs}
-      '')
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux (
+      lib.optionalString (commandLineArgs != "") ''
+        wrapProgram "$out/bin/opencode-desktop" --add-flags ${lib.escapeShellArg commandLineArgs}
       ''
-        runHook postInstall
+      + ''
+        for size in 16 22 24 32 48 64 128 256; do
+          install -Dm644 "apps/desktop/assets/icon-prod/linux/$size.png" \
+            "$out/share/icons/hicolor/''${size}x''${size}/apps/ai.opencode.desktop.png"
+        done
+        install -Dm644 apps/desktop/assets/icon-prod/art-512.png \
+          "$out/share/icons/hicolor/512x512/apps/ai.opencode.desktop.png"
+
+        # Bundled CLI discovered by apps/desktop/src/workspace/servers/sidecar/cli.rs (`find_bundled_cli`).
+        install -Dm755 ${lib.getExe opencode} "$out/share/opencode/opencode-cli"
+        printf '%s\n' "${opencode.version}" > "$out/share/opencode/opencode-cli.version"
+
+        install -Dm644 LICENSE "$out/share/doc/opencode-desktop/LICENSE"
+        install -Dm644 THIRD_PARTY_NOTICES.md "$out/share/doc/opencode-desktop/THIRD_PARTY_NOTICES.md"
       ''
-    ];
+    )
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/OpenCode.app/Contents"
+      mkdir -p "$app/MacOS" "$app/Resources"
+      mv "$out/bin/opencode-desktop" "$app/MacOS/opencode-desktop"
+      makeWrapper "$app/MacOS/opencode-desktop" "$out/bin/opencode-desktop"${
+        lib.optionalString (commandLineArgs != "") " --add-flags ${lib.escapeShellArg commandLineArgs}"
+      }
 
-  stripDebugList = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-    "Applications/OpenCode.app/Contents/MacOS"
-  ];
+      install -Dm644 apps/desktop/assets/icon-prod/icon.icns "$app/Resources/icon.icns"
+      install -Dm755 ${lib.getExe opencode} "$app/Resources/opencode-cli"
+      printf '%s\n' "${opencode.version}" > "$app/Resources/opencode-cli.version"
+      install -Dm644 LICENSE "$app/Resources/LICENSE"
+      install -Dm644 THIRD_PARTY_NOTICES.md "$app/Resources/THIRD_PARTY_NOTICES.md"
+
+      cat > "$app/Info.plist" <<EOF
+      <?xml version="1.0" encoding="UTF-8"?>
+      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+      <plist version="1.0"><dict>
+        <key>CFBundleName</key><string>OpenCode</string>
+        <key>CFBundleDisplayName</key><string>OpenCode</string>
+        <key>CFBundleIdentifier</key><string>ai.opencode.desktop.nix</string>
+        <key>CFBundleExecutable</key><string>opencode-desktop</string>
+        <key>CFBundleIconFile</key><string>icon</string>
+        <key>CFBundlePackageType</key><string>APPL</string>
+        <key>CFBundleShortVersionString</key><string>${finalAttrs.version}</string>
+        <key>CFBundleVersion</key><string>1</string>
+        <key>LSMinimumSystemVersion</key><string>13.0</string>
+        <key>NSHighResolutionCapable</key><true/>
+        <key>NSSupportsAutomaticGraphicsSwitching</key><true/>
+        <key>LSApplicationCategoryType</key><string>public.app-category.developer-tools</string>
+        <key>CFBundleURLTypes</key><array><dict>
+          <key>CFBundleURLName</key><string>ai.opencode.desktop</string>
+          <key>CFBundleURLSchemes</key><array><string>opencode</string></array>
+        </dict></array>
+        <key>NSLocalNetworkUsageDescription</key><string>OpenCode connects to devices on your local network for SSH servers you add, commands you run in its terminals, and sites you open in the browser pane.</string>
+        <key>NSMicrophoneUsageDescription</key><string>OpenCode uses the microphone when you dictate prompts or join voice sessions.</string>
+      </dict></plist>
+      EOF
+    '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ${lib.getExe rcodesign} sign $out/Applications/OpenCode.app
+  # Add dlopen runtime libraries (Wayland, libxkbcommon, Vulkan, EGL, X11, fontconfig, D-Bus)
+  # directly to DT_RUNPATH after fixupPhase's shrink-rpath so child terminals don't inherit LD_LIBRARY_PATH.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath "${lib.makeLibraryPath linuxRuntimeLibs}" "$out/bin/opencode-desktop"
+    if [ -e "$out/bin/.opencode-desktop-wrapped" ]; then
+      patchelf --add-rpath "${lib.makeLibraryPath linuxRuntimeLibs}" "$out/bin/.opencode-desktop-wrapped"
+    fi
   '';
 
+  passthru = {
+    updateScript = [ ./update.py ];
+    ghosttyVtZigCache = ghosttyVtZigCache;
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    # Libraries for NixOS `programs.nix-ld.libraries` to support the optional runtime-downloaded
+    # browser (CEF) and Office preview sidecar engines.
+    nixLdLibraries = linuxRuntimeLibs ++ linuxEngineLibs;
+  };
+
   meta = {
-    description = "AI coding agent desktop client";
-    homepage = "https://opencode.ai";
+    description = "OpenCode Desktop App";
+    longDescription = ''
+      Native Rust/Rune OpenCode Desktop application with bundled OpenCode CLI sidecar and
+      embedded Ghostty VT terminal. On stock NixOS, the optional runtime-downloaded Chromium/CEF
+      browser pane and Office preview engines require `programs.nix-ld.enable = true` with
+      `programs.nix-ld.libraries = pkgs.opencode-desktop.passthru.nixLdLibraries`.
+    '';
+    mainProgram = "opencode-desktop";
     inherit (opencode.meta)
       changelog
+      homepage
       license
       maintainers
       platforms
       ;
-    mainProgram = "opencode-desktop";
   };
 })
diff --git a/pkgs/by-name/op/opencode-desktop/update.py b/pkgs/by-name/op/opencode-desktop/update.py
new file mode 100755
index 000000000000..26ac62ba13e9
--- /dev/null
+++ b/pkgs/by-name/op/opencode-desktop/update.py
@@ -0,0 +1,127 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 nix-update nix gitMinimal nixfmt
+
+import json
+import re
+import subprocess
+from pathlib import Path
+
+
+def run(cmd: list[str]) -> None:
+    print("+", " ".join(cmd), flush=True)
+    subprocess.run(cmd, check=True)
+
+
+def capture(cmd: list[str]) -> str:
+    print("+", " ".join(cmd), flush=True)
+    return subprocess.check_output(cmd, text=True)
+
+
+def extract(pattern: str, text: str) -> str:
+    match = re.search(pattern, text, re.S)
+    if match is None:
+        raise SystemExit(f"opencode-desktop update: could not find {pattern!r}")
+    return match.group(1)
+
+
+def main() -> None:
+    root = Path(capture(["git", "rev-parse", "--show-toplevel"]).strip())
+    package_file = root / "pkgs/by-name/op/opencode-desktop/package.nix"
+
+    run(["nix-update", "opencode", "--subpackage", "bunDeps", "--format"])
+    run(["nix-update", "opencode-desktop", "--version", "skip", "--no-src", "--format"])
+
+    root_nix = json.dumps(str(root))
+    source = Path(
+        capture(
+            [
+                "nix-build",
+                "--no-out-link",
+                "-E",
+                f"let pkgs = import {root_nix} {{}}; in pkgs.opencode.src",
+            ]
+        )
+        .strip()
+        .splitlines()[-1]
+    )
+
+    support = (source / "packages/desktop/crates/terminal/build_support.rs").read_text()
+    build_rs = (source / "packages/desktop/crates/terminal/build.rs").read_text()
+
+    ghostty_version = extract(r'GHOSTTY_VERSION\s*:\s*&str\s*=\s*"([^"]+)"', support)
+    tarball_url = extract(r'GHOSTTY_TARBALL_URL\s*:\s*&str\s*=\s*"([^"]+)"', support)
+    tarball_sha256 = extract(
+        r'GHOSTTY_TARBALL_SHA256\s*:\s*&str\s*=\s*"([0-9a-fA-F]{64})"', support
+    )
+    tarball_hash = capture(
+        [
+            "nix",
+            "hash",
+            "convert",
+            "--hash-algo",
+            "sha256",
+            "--from",
+            "base16",
+            "--to",
+            "sri",
+            tarball_sha256,
+        ]
+    ).strip()
+    arocc_github = extract(r'AROCC_GITHUB\s*:\s*&str\s*=\s*"([^"]+)"', build_rs)
+
+    text = package_file.read_text()
+    updated = re.sub(
+        r'ghosttyVersion = "[^"]*";',
+        lambda _: f'ghosttyVersion = "{ghostty_version}";',
+        text,
+        count=1,
+    )
+    updated = re.sub(
+        r'aroccGithub = "[^"]*";',
+        lambda _: f'aroccGithub = "{arocc_github}";',
+        updated,
+        count=1,
+    )
+    updated = re.sub(
+        r'(ghosttyVtTarball = fetchurl \{\s*url = ")[^"]*(";\s*hash = ")[^"]*(";)',
+        lambda m: m.group(1) + tarball_url + m.group(2) + tarball_hash + m.group(3),
+        updated,
+        count=1,
+        flags=re.S,
+    )
+
+    if updated != text:
+        package_file.write_text(updated)
+        expr = f"""
+        let
+          pkgs = import {root_nix} {{}};
+          cache = pkgs.opencode-desktop.passthru.ghosttyVtZigCache;
+        in
+          cache.overrideAttrs (_: {{
+            outputHash = pkgs.lib.fakeHash;
+            outputHashAlgo = "sha256";
+            outputHashMode = "recursive";
+          }})
+        """
+        proc = subprocess.run(
+            ["nix-build", "--no-out-link", "--expr", expr],
+            text=True,
+            capture_output=True,
+        )
+        match = re.search(r"got:\s+(sha256-[A-Za-z0-9+/=]+)", proc.stderr)
+        if match is None:
+            raise SystemExit(
+                "opencode-desktop update: failed to compute ghosttyVtZigCache hash\n"
+                + proc.stderr
+            )
+        updated = re.sub(
+            r'(    outputHash = ")[^"]*(";)',
+            lambda m: m.group(1) + match.group(1) + m.group(2),
+            updated,
+            count=1,
+        )
+        package_file.write_text(updated)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index b82005622fac..f77fd219fa37 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -11,7 +11,6 @@
   makeBinaryWrapper,
   models-dev,
   nodejs,
-  nix-update-script,
   ripgrep,
   sysctl,
   versionCheckHook,
@@ -73,7 +72,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.5.1";
+  version = "2.6.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X+eH+8sXI22E69d5zDWLtISmPag/T/32Q8qt7euEM2c=";
+    hash = "sha256-ZEY9ArUsUh+R+3W0oa65towQKpy74sgEuyYpKpNsfmc=";
   };
 
   postPatch =
@@ -101,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   bunDeps = fetchBunDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-JD3M2ZXdpoOSLM6KawcIaSvYvPe0FDRtvhLalgnf3pA=";
+    hash = "sha256-7kLQ0Jzj/itC3SIMnw899GAYEfnXFN37RNgq3cadj7g=";
   };
 
   nativeBuildInputs = [
@@ -134,9 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     bun install \
       --filter './' \
-      --filter './packages/app' \
       --filter './packages/cli' \
-      --filter './packages/desktop' \
       --offline \
       --frozen-lockfile \
       --ignore-scripts
@@ -150,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     cd ./packages/cli
-    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep
+    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep --skip-web-ui
     bun --bun ./script/schema.ts cli.json
     bun --bun ../schema/script/config-schema.ts config.json
 
@@ -223,12 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
       config = "${finalAttrs.finalPackage}/share/config.json";
       theme = "${finalAttrs.finalPackage}/share/theme.json";
     };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "bunDeps"
-      ];
-    };
+    updateScript = [ ../opencode-desktop/update.py ];
   };
 
   meta = {
