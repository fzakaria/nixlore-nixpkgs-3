From: "Sha1rholder" <sha1rholder@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepseek-harness-desktop: init at 0.4.0-rc.1
Date: Mon, 28 Dec 2026 20:30:12 +0000
Message-ID: <608649.patch.1167b27a88d2@nixpkgs.nixlore.dev>
In-Reply-To: <608649@nixpkgs.nixlore.dev>
References: <608649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608649/commits/1167b27a88d2e92c502f975d8913e6e78bb9129f
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Antigravity gemini-neon, OpenAI Codex gpt-6.3-astra
---
 .../de/deepseek-harness-desktop/darwin.nix    |  44 +++
 .../de/deepseek-harness-desktop/linux.nix     | 250 ++++++++++++++++++
 .../de/deepseek-harness-desktop/package.nix   |  98 +++++++
 3 files changed, 392 insertions(+)
 create mode 100644 pkgs/by-name/de/deepseek-harness-desktop/darwin.nix
 create mode 100644 pkgs/by-name/de/deepseek-harness-desktop/linux.nix
 create mode 100644 pkgs/by-name/de/deepseek-harness-desktop/package.nix

diff --git a/pkgs/by-name/de/deepseek-harness-desktop/darwin.nix b/pkgs/by-name/de/deepseek-harness-desktop/darwin.nix
new file mode 100644
index 000000000000..54073afff30e
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-harness-desktop/darwin.nix
@@ -0,0 +1,44 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+  mkPassthru,
+  commandLineArgs,
+
+  lib,
+  stdenvNoCC,
+  unzip,
+  makeShellWrapper,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+  passthru = mkPassthru finalAttrs.finalPackage;
+
+  nativeBuildInputs = [
+    unzip
+    makeShellWrapper
+  ];
+
+  sourceRoot = ".";
+  # Preserve the signature of the upstream app bundle.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    mv "${meta.mainDarwinApp}" "$out/Applications/"
+    makeShellWrapper "$out/Applications/${meta.mainDarwinApp}/Contents/MacOS/DeepSeek Harness" \
+      "$out/bin/${pname}" \
+      ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/de/deepseek-harness-desktop/linux.nix b/pkgs/by-name/de/deepseek-harness-desktop/linux.nix
new file mode 100644
index 000000000000..55d8462851d5
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-harness-desktop/linux.nix
@@ -0,0 +1,250 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+  mkPassthru,
+  commandLineArgs,
+
+  lib,
+  stdenv,
+  appimageTools,
+  asar,
+  autoPatchelfHook,
+  bashInteractive,
+  imagemagick,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  at-spi2-core,
+  bubblewrap,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  glib,
+  gtk3,
+  libGL,
+  libayatana-appindicator,
+  libgbm,
+  libnotify,
+  libpulseaudio,
+  libsecret,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxcrypt-legacy,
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
+  systemdLibs,
+  vulkan-loader,
+  xdg-user-dirs,
+  xdg-utils,
+  zlib,
+  writeShellScript,
+}:
+
+let
+  # Minimal desktops may not initialize user-dirs.dirs. Respect existing
+  # configurations, including an explicitly disabled Documents directory.
+  # Remove this helper and the workspace controller patch once the packaged release
+  # includes a fix for https://github.com/deepseek-ai/deepseek-harness/discussions/16218
+  documentsDirectory = writeShellScript "dsh-documents-directory" ''
+    if [[ -f "''${XDG_CONFIG_HOME:-$HOME/.config}/user-dirs.dirs" ]]; then
+      directory="$(${lib.getExe' xdg-user-dirs "xdg-user-dir"} DOCUMENTS)" || exit 1
+      # A disabled directory resolves to $HOME/ with a trailing slash, which
+      # defeats the controller's string comparison. Report it as unavailable.
+      if [[ "$directory" -ef "$HOME" ]]; then
+        exit 0
+      fi
+    else
+      directory="$HOME/Documents"
+    fi
+    printf '%s\n' "$directory"
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+  passthru = mkPassthru finalAttrs.finalPackage;
+
+  appimageContents = appimageTools.extract {
+    inherit (finalAttrs) pname version src;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+  dontWrapGApps = true;
+  dontAutoPatchelf = true;
+
+  nativeBuildInputs = [
+    asar
+    autoPatchelfHook
+    imagemagick
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gtk3
+    libgbm
+    libx11
+    libxcb
+    libxcomposite
+    libxcrypt-legacy
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    pango
+    stdenv.cc.cc.lib
+    systemdLibs
+    zlib
+  ];
+
+  runtimeDependencies = map lib.getLib [
+    libGL
+    libayatana-appindicator
+    libnotify
+    libpulseaudio
+    libsecret
+    libxscrnsaver
+    libxtst
+    stdenv.cc.cc.lib
+    systemdLibs
+    vulkan-loader
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    # Bundled musl variants of koffi and @deepseek-ai/node-addon-system are unused on glibc systems.
+    "libc.musl-x86_64.so.1"
+    "libc.so"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/deepseek-harness-desktop $out/bin
+
+    cp -r ${finalAttrs.appimageContents}/. $out/lib/deepseek-harness-desktop/
+    chmod -R u+w $out/lib/deepseek-harness-desktop
+
+    # The persistent PTY shell fails to start on NixOS because it defaults to /bin/bash.
+    # Remove when https://github.com/deepseek-ai/deepseek-harness/discussions/1913 solved.
+    archive=$out/lib/deepseek-harness-desktop/resources/app.asar
+    asar extract "$archive" app
+    substituteInPlace app/dsh/node_modules/@deepseek-ai/dsh-terminal-bash/lib/index.js \
+      --replace-fail 'const DEFAULT_BASH_SHELL = "/bin/bash";' \
+        'const DEFAULT_BASH_SHELL = "${lib.getExe bashInteractive}";'
+
+    substituteInPlace app/dsh/node_modules/@deepseek-ai/dsh-api-workspace-controller/lib/index.js \
+      --replace-fail 'run("xdg-user-dir", ["DOCUMENTS"]' 'run("${documentsDirectory}", []'
+
+    # Preserve executable bits lost across asar extract/pack.
+    while IFS= read -r -d "" file; do
+      chmod +x "app/$file"
+    done < <(cd "${finalAttrs.appimageContents}/resources/app.asar.unpacked" && find . -type f -perm /111 -print0)
+
+    # Keep unpacked packages and native binaries accessible outside the ASAR.
+    unpackedDirs=$(
+      cd "$archive.unpacked"
+      find dsh -type d -exec test -f '{}/package.json' \; -print -prune | sort | paste -sd,
+    )
+    rm -rf "$archive" "$archive.unpacked"
+    unpackDirArg=()
+    if [[ -n "$unpackedDirs" ]]; then
+      if [[ "$unpackedDirs" == *,* ]]; then
+        unpackDirArg=(--unpack-dir "{$unpackedDirs}")
+      else
+        unpackDirArg=(--unpack-dir "$unpackedDirs")
+      fi
+    fi
+    asar pack app "$archive" \
+      "''${unpackDirArg[@]}" \
+      --unpack '{*.node,*.so,*.so.*,rg,landlock-run}'
+
+    # Remove AppImage-specific wrappers, bundled legacy libs, and auto-updater config.
+    # Absent resources/app-update.yml cleanly disables the built-in electron-updater.
+    rm -rf \
+      $out/lib/deepseek-harness-desktop/AppRun \
+      $out/lib/deepseek-harness-desktop/deepseek-harness.desktop \
+      $out/lib/deepseek-harness-desktop/deepseek-harness.png \
+      $out/lib/deepseek-harness-desktop/.DirIcon \
+      $out/lib/deepseek-harness-desktop/usr \
+      $out/lib/deepseek-harness-desktop/resources/app-update.yml
+
+    install -Dm644 ${finalAttrs.appimageContents}/deepseek-harness.desktop \
+      $out/share/applications/deepseek-harness.desktop
+    substituteInPlace $out/share/applications/deepseek-harness.desktop \
+      --replace-fail "Exec=AppRun %U" "Exec=deepseek-harness-desktop %U"
+    sed -i '/^X-AppImage-Version=/d' $out/share/applications/deepseek-harness.desktop
+
+    iconSrc="${finalAttrs.appimageContents}/usr/share/icons/hicolor/1024x1024/apps/deepseek-harness.png"
+    install -Dm644 "$iconSrc" \
+      $out/share/icons/hicolor/1024x1024/apps/deepseek-harness.png
+    for size in 16 24 32 48 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+      magick "$iconSrc" -resize ''${size}x''${size} \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/deepseek-harness.png
+    done
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    addAutoPatchelfSearchPath $out/lib/deepseek-harness-desktop
+    addAutoPatchelfSearchPath $out/lib/deepseek-harness-desktop/resources/runtime/primary-runtime/dependencies/python/lib
+    addAutoPatchelfSearchPath $out/lib/deepseek-harness-desktop/resources/runtime/primary-runtime/dependencies/python/lib/python3.12/site-packages/numpy.libs
+    addAutoPatchelfSearchPath $out/lib/deepseek-harness-desktop/resources/runtime/primary-runtime/dependencies/python/lib/python3.12/site-packages/pillow.libs
+
+    makeShellWrapper $out/lib/deepseek-harness-desktop/deepseek-harness $out/bin/deepseek-harness-desktop \
+      "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          bubblewrap
+          xdg-utils
+        ]
+      } \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
+  '';
+
+  postFixup = ''
+    autoPatchelf -- "$out"
+
+    # patchelf corrupts the prebuilt sharp libvips-cpp shared library's ELF layout,
+    # causing segfaults on dlopen. Restore the untouched library after autoPatchelf
+    # has resolved sharp.node's RPATH; libstdc++/libgcc are loaded via sharp.node and
+    # the host process runtimeDependencies.
+    cp -af \
+      ${finalAttrs.appimageContents}/resources/app.asar.unpacked/dsh/node_modules/sharp/linux-x64/sharp/src/build/Release/libvips-cpp.so* \
+      $out/lib/deepseek-harness-desktop/resources/app.asar.unpacked/dsh/node_modules/sharp/linux-x64/sharp/src/build/Release/
+  '';
+
+})
diff --git a/pkgs/by-name/de/deepseek-harness-desktop/package.nix b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
new file mode 100644
index 000000000000..69262fd87aa1
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+  fetchurl,
+  writeShellApplication,
+  curl,
+  yq-go,
+  common-updater-scripts,
+  testers,
+  commandLineArgs ? "",
+}:
+
+let
+  inherit (stdenvNoCC.hostPlatform) isDarwin system;
+  pname = "deepseek-harness-desktop";
+  version = "0.4.0-rc.1";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://download.deepseek.com/dsh-desk/bin/linux-x64/stable/deepseek-harness-${version}-linux-x86_64.AppImage";
+      hash = "sha256-5BQ6lXbTMbATuGtxtWakrHP4+utwXkJebxBZOIIjJPY=";
+    };
+    aarch64-darwin = {
+      url = "https://download.deepseek.com/dsh-desk/bin/mac-arm64/stable/deepseek-harness-${version}-mac-arm64.zip";
+      hash = "sha256-IqMu7gLU1hxNU0naFdlwHq6Eld6FpJlckJAZWsxeOhk=";
+    };
+  };
+
+  resources =
+    if isDarwin then
+      "Applications/${meta.mainDarwinApp}/Contents/Resources"
+    else
+      "lib/${pname}/resources";
+
+  mkPassthru = package: {
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-deepseek-harness-desktop";
+      runtimeInputs = [
+        curl
+        yq-go
+        common-updater-scripts
+      ];
+      text = ''
+        feeds=https://download.deepseek.com/dsh-desk/feeds
+        linux="$(curl -fsSL "$feeds/linux-x64/stable-linux.yml")"
+        version="$(yq -e '.version' - <<< "$linux")"
+        if [[ "$version" == "${version}" ]]; then
+          exit 0
+        fi
+
+        mac="$(curl -fsSL "$feeds/mac-arm64/stable-mac.yml")"
+        macVersion="$(yq -e '.version' - <<< "$mac")"
+        if [[ "$version" != "$macVersion" ]]; then
+          echo "Waiting for matching Linux and macOS releases" >&2
+          exit 0
+        fi
+
+        linuxHash="$(yq -e '.sha512' - <<< "$linux")"
+        macHash="$(yq -e '.sha512' - <<< "$mac")"
+        update-source-version ${pname} "$version" "sha512-$linuxHash" --system=x86_64-linux
+        update-source-version ${pname} "$version" "sha512-$macHash" --system=aarch64-darwin --ignore-same-version
+      '';
+    });
+    tests.cli-version = testers.testVersion {
+      inherit package;
+      command = ''HOME=$TMPDIR "${package}/${resources}/runtime/cli/bin/dsh" --version'';
+    };
+  };
+
+  meta = {
+    description = "Official desktop AI agent harness application of Deepseek";
+    longDescription = ''
+      DeepSeek Harness Desktop is the official Electron desktop application for
+      DeepSeek Harness (dsh), bundling the dsh runtime, web workspace UI, and
+      supporting runtimes in a native desktop shell.
+    '';
+    homepage = "https://github.com/deepseek-ai/deepseek-harness";
+    downloadPage = "https://www.deepseek.com/harness/";
+    changelog = "https://github.com/deepseek-ai/deepseek-harness/releases/tag/dsh-v${version}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "deepseek-harness-desktop";
+    mainDarwinApp = "DeepSeek Harness.app";
+    platforms = builtins.attrNames sources;
+    maintainers = with lib.maintainers; [ Sha1rholder ];
+  };
+in
+callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit
+    pname
+    version
+    meta
+    mkPassthru
+    commandLineArgs
+    ;
+  src = fetchurl (sources.${system} or (throw "Unsupported system: ${system}"));
+}
