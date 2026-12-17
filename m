From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode{,-desktop}: 2.5.1 -> 2.6.3
Date: Thu, 17 Dec 2026 09:36:29 +0000
Message-ID: <603606.patch.1cc7e2c0672b@nixpkgs.nixlore.dev>
In-Reply-To: <603606@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606/commits/1cc7e2c0672b5ce2a02cb805fc075528a811160b
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anomalyco/opencode/compare/v2.5.1...v2.6.3

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.6.3

opencode 2.6.x embeds the new Rune web UI, whose wasm bundle is not built
yet. Pass --skip-web-ui for now, matching upstream's flake, and drop the
removed packages/app and packages/desktop workspace filters.

opencode-desktop was rewritten upstream in Rust/Rune. Replace the
Electron-based derivation with the native desktop package based on
upstream's nix/desktop.nix. Use cargoHash instead of vendoring Cargo.lock,
and add cctools/xcbuild on Darwin for Ghostty's xcrun/nmedit step and
rewrite its absolute system tool paths.
---
 pkgs/by-name/op/opencode-desktop/package.nix | 521 ++++++++++++-------
 pkgs/by-name/op/opencode/package.nix         |  10 +-
 2 files changed, 351 insertions(+), 180 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 9a7d0727263f..95a81502b27a 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -1,227 +1,400 @@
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
+  xz,
   zstd,
-
-  commandLineArgs ? "",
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
+  zigVersion = "0.17.0";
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
+  zigArchiveNames = {
+    x86_64-linux = "zig-x86_64-linux-${zigVersion}.tar.xz";
+    aarch64-linux = "zig-aarch64-linux-${zigVersion}.tar.xz";
+    aarch64-darwin = "zig-aarch64-macos-${zigVersion}.tar.xz";
+  };
 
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
+  zigHashes = {
+    x86_64-linux = "sha256-HL6d+fJ+a3jRTMvKQ7ZwOkBO957xxGPekB1/CI1OICY=";
+    aarch64-linux = "sha256-no0RZh1K471XcCo4MngeI60VHd5XmOFqXM1QP2UjT/g=";
+    aarch64-darwin = "sha256-tgfpuSNHkKAIEWrlvbccYkO4S5+0KlOp5w/eQcBsU2o=";
+  };
 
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
+  zigMirrors = name: [
+    "https://ziglang.org/download/${zigVersion}/${name}"
+    "https://ziglang.freetls.fastly.net/${name}"
+    "https://pkg.hexops.org/zig/${name}"
+    "https://zigmirror.hryx.net/zig/${name}"
+    "https://zig.linus.dev/zig/${name}"
   ];
 
-  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
-    (lib.getLib stdenv.cc.cc)
-  ];
+  mkZigArchive =
+    system:
+    let
+      name =
+        zigArchiveNames.${system} or (throw "Unsupported build platform for zig ${zigVersion}: ${system}");
+    in
+    fetchurl {
+      urls = zigMirrors name;
+      hash = zigHashes.${system};
+    };
 
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    NODE_OPTIONS = "--max-old-space-size=4096";
-    OPENCODE_CHANNEL = "prod";
-    MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
-    OPENCODE_DISABLE_MODELS_FETCH = true;
-    OPENCODE_VERSION = finalAttrs.version;
+  zigArchive = mkZigArchive stdenv.buildPlatform.system;
+
+  zigToolchain = stdenvNoCC.mkDerivation {
+    pname = "zig";
+    version = zigVersion;
+    src = zigArchive;
+    nativeBuildInputs = [ xz ];
+    dontConfigure = true;
+    dontBuild = true;
+    dontFixup = true;
+    installPhase = ''
+      mkdir -p "$out"
+      cp -R ./* "$out/"
+    '';
   };
 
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
+  # Pre-fetched Zig global package cache (`p/*.tar.gz`) for libghostty-vt.
+  # Zig 0.17+ writes deterministic tar+gzip archives (mtime=0, mode=0664, sorted POSIX paths).
+  ghosttyVtZigCache = stdenvNoCC.mkDerivation {
+    pname = "ghostty-vt-zig-cache";
+    version = ghosttyVersion;
+    src = ghosttyVtTarball;
 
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
+    nativeBuildInputs = [
+      git
+      cacert
+    ];
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
 
-  buildPhase = ''
-    runHook preBuild
+    dontConfigure = true;
+    dontFixup = true;
 
-    cd packages/desktop
+    buildPhase = ''
+      export HOME="$TMPDIR"
+      export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+      export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache"
+      mkdir -p "$ZIG_GLOBAL_CACHE_DIR"
 
-    # Copy prod icons
-    mkdir -p resources/icons
-    cp -R icons/prod/* resources/icons/
+      # Mirror fallback matching crates/terminal/build.rs prefetch_arocc.
+      ${zigToolchain}/zig fetch "${aroccGithub}" || true
 
-    cli_package=$(bun -e 'import { getCurrentCli } from "./script/utils.ts"; console.log(getCurrentCli().package.replace("@opencode/", ""))')
-    mkdir -p "../cli/dist/$cli_package/bin"
-    cp ${lib.getExe opencode} "../cli/dist/$cli_package/bin/opencode"
-    echo '{"version":"${opencode.version}"}' > "../cli/dist/$cli_package/package.json"
+      # `--help` runs full `configure` (resolving all eager + lazy dependencies for these flags)
+      # and exits cleanly without compiling object files.
+      ${zigToolchain}/zig build \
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
 
-    # Build with electron-vite
-    bun run build
+    installPhase = ''
+      mkdir -p "$out/p"
+      cp "$TMPDIR/zig-cache"/p/*.tar.gz "$out/p/"
+    '';
 
-    # Package with electron-builder (unpacked directory mode)
-    cp -r ${electron.dist} "$HOME/.electron-dist"
-    chmod -R u+w $HOME/.electron-dist
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-uLbaDoikmVKYaTaRSqTss2QFd58h1TyeLYO51twy9AE=";
+  };
 
-    npx electron-builder --dir \
-      --config=electron-builder.config.ts \
-      --config.electronDist="$HOME/.electron-dist" \
-      --config.electronVersion=${electron.version} \
-      ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "--config.mac.identity=null"}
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
 
-    cd ../..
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
 
-    runHook postBuild
-  '';
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = opencode.src;
+  sourceRoot = "${opencode.src.name}/packages/desktop";
+
+  cargoHash = "sha256-Db+K0atzEXezJo1zW/Qyc8E3TyCa8p6CORnY+Ackog8=";
+
+  cargoBuildFlags = [
+    "-p"
+    "opencode-desktop"
+  ];
+
+  # packages/desktop has no unit/integration tests by repo policy.
+  doCheck = false;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeBinaryWrapper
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
 
-  desktopItems = lib.optional stdenvNoCC.hostPlatform.isLinux (makeDesktopItem {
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
+    ZIG = "${zigToolchain}/zig";
+  };
+
+  postPatch = ''
+    patchShebangs apps/desktop/scripts scripts
+    # nixpkgs' importCargoLock only vendors [[package]] entries, omitting [[patch.unused]].
+    # Strip unused [patch.crates-io] git patches listed in Cargo.lock so offline Cargo succeeds.
+    awk '
+      /^\[\[patch\.unused\]\]/ { in_unused = 1; next }
+      /^\[\[/ { in_unused = 0 }
+      in_unused && /^name = "/ {
+        sub(/^name = "/, ""); sub(/"$/, "");
+        print
+      }
+    ' Cargo.lock | while IFS= read -r pkg; do
+      sed -i "/^$pkg = { git = /d" Cargo.toml
+    done
+  '';
+
+  preBuild = ''
+    # vendored git workspace crates are flattened to <name>-<version>, so rune-paint/build.rs
+    # cannot resolve ../rune-render/src/shaders. Stage the WGSL files inside rune-paint's
+    # built-in shaders/ fallback (matching Rune's published .crate layout).
+    vendor_dir="$NIX_BUILD_TOP/$(basename "$cargoDeps")"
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
 
-        makeWrapper ${lib.getExe electron} $out/bin/opencode-desktop \
-          --inherit-argv0 \
-          --set ELECTRON_FORCE_IS_PACKAGED 1 \
-          --add-flags $out/opt/opencode-desktop/resources/app.asar \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-          --add-flags ${lib.escapeShellArg commandLineArgs}
-      '')
-      ''
-        runHook postInstall
-      ''
-    ];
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
 
-  stripDebugList = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-    "Applications/OpenCode.app/Contents/MacOS"
-  ];
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      for size in 16 22 24 32 48 64 128 256; do
+        install -Dm644 "apps/desktop/assets/icon-prod/linux/$size.png" \
+          "$out/share/icons/hicolor/''${size}x''${size}/apps/ai.opencode.desktop.png"
+      done
+      install -Dm644 apps/desktop/assets/icon-prod/art-512.png \
+        "$out/share/icons/hicolor/512x512/apps/ai.opencode.desktop.png"
+
+      # Bundled CLI discovered by apps/desktop/src/workspace/servers/sidecar/cli.rs (`find_bundled_cli`).
+      install -Dm755 ${lib.getExe opencode} "$out/share/opencode/opencode-cli"
+      printf '%s\n' "${opencode.version}" > "$out/share/opencode/opencode-cli.version"
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ${lib.getExe rcodesign} sign $out/Applications/OpenCode.app
+      install -Dm644 LICENSE "$out/share/doc/opencode-desktop/LICENSE"
+      install -Dm644 THIRD_PARTY_NOTICES.md "$out/share/doc/opencode-desktop/THIRD_PARTY_NOTICES.md"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/OpenCode.app/Contents"
+      mkdir -p "$app/MacOS" "$app/Resources"
+      mv "$out/bin/opencode-desktop" "$app/MacOS/opencode-desktop"
+      makeWrapper "$app/MacOS/opencode-desktop" "$out/bin/opencode-desktop"
+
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
+
+  # Add dlopen runtime libraries (Wayland, libxkbcommon, Vulkan, EGL, X11, fontconfig, D-Bus)
+  # directly to DT_RUNPATH after fixupPhase's shrink-rpath so child terminals don't inherit LD_LIBRARY_PATH.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath "${lib.makeLibraryPath linuxRuntimeLibs}" "$out/bin/opencode-desktop"
   '';
 
+  passthru = lib.optionalAttrs stdenv.hostPlatform.isLinux {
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
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index b82005622fac..e1d2246697a4 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.5.1";
+  version = "2.6.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X+eH+8sXI22E69d5zDWLtISmPag/T/32Q8qt7euEM2c=";
+    hash = "sha256-YgV1j2zzdBMI3id1HE93jSPp1900LV1Yur/bhXZC2hE=";
   };
 
   postPatch =
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   bunDeps = fetchBunDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-JD3M2ZXdpoOSLM6KawcIaSvYvPe0FDRtvhLalgnf3pA=";
+    hash = "sha256-7kLQ0Jzj/itC3SIMnw899GAYEfnXFN37RNgq3cadj7g=";
   };
 
   nativeBuildInputs = [
@@ -134,9 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     bun install \
       --filter './' \
-      --filter './packages/app' \
       --filter './packages/cli' \
-      --filter './packages/desktop' \
       --offline \
       --frozen-lockfile \
       --ignore-scripts
@@ -150,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     cd ./packages/cli
-    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep
+    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep --skip-web-ui
     bun --bun ./script/schema.ts cli.json
     bun --bun ../schema/script/config-schema.ts config.json
 
