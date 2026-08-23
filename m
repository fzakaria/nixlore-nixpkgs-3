From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Sun, 23 Aug 2026 18:05:37 +0000
Message-ID: <555814.patch.bb28ce8a72b9@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814/commits/bb28ce8a72b9a03eb8877ef8bd6c1b9ed779efde
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain upstream 0.1.8 packaging, align the desktop identity with Electron, and reinstall production-only pnpm dependencies per variant.

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/t3/t3code-cli/package.nix        | 116 ++++++++
 .../t3/t3code-cli/resource-monitor.nix        |  25 ++
 pkgs/by-name/t3/t3code-cli/unwrapped.nix      | 230 ++++++++++++++++
 pkgs/by-name/t3/t3code-desktop/package.nix    | 145 ++++++++++
 pkgs/by-name/t3/t3code/package.nix            | 118 --------
 pkgs/by-name/t3/t3code/resource-monitor.nix   |  25 --
 pkgs/by-name/t3/t3code/unwrapped.nix          | 257 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 8 files changed, 517 insertions(+), 400 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code-cli/package.nix
 create mode 100644 pkgs/by-name/t3/t3code-cli/resource-monitor.nix
 create mode 100644 pkgs/by-name/t3/t3code-cli/unwrapped.nix
 create mode 100644 pkgs/by-name/t3/t3code-desktop/package.nix
 delete mode 100644 pkgs/by-name/t3/t3code/package.nix
 delete mode 100644 pkgs/by-name/t3/t3code/resource-monitor.nix
 delete mode 100644 pkgs/by-name/t3/t3code/unwrapped.nix

diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
new file mode 100644
index 000000000000..6cb7385edcb6
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  callPackage,
+  cloudflared,
+  symlinkJoin,
+  makeBinaryWrapper,
+  enableAzureDevOps ? false,
+  azure-cli,
+  azure-cli-extensions,
+  enableBitbucket ? false,
+  bitbucket-cli,
+  enableClaude ? false,
+  claude-code,
+  enableCodex ? true,
+  codex,
+  enableCursor ? false,
+  code-cursor,
+  enableCursorCli ? false,
+  cursor-cli,
+  enableGitHub ? true,
+  gh,
+  enableGit ? true,
+  git,
+  enableGitLab ? false,
+  glab,
+  enableJujutsu ? false,
+  jujutsu,
+  enableOpencode ? false,
+  opencode,
+  enableResourceMonitor ? true,
+  enableTelemetry ? false,
+  t3code-unwrapped ? callPackage ./unwrapped.nix { },
+  t3code-resource-monitor ? callPackage ./resource-monitor.nix { inherit t3code-unwrapped; },
+}:
+
+let
+  runtimePackages =
+    lib.optionals enableAzureDevOps [
+      (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
+    ]
+    ++ lib.optionals enableBitbucket [ bitbucket-cli ]
+    ++ lib.optionals enableClaude [ claude-code ]
+    ++ lib.optionals enableCodex [ codex ]
+    ++ lib.optionals enableCursor [ code-cursor ]
+    ++ lib.optionals enableCursorCli [ cursor-cli ]
+    ++ lib.optionals enableGitHub [ gh ]
+    ++ lib.optionals enableGit [ git ]
+    ++ lib.optionals enableGitLab [ glab ]
+    ++ lib.optionals enableJujutsu [ jujutsu ]
+    ++ lib.optionals enableOpencode [ opencode ];
+
+  # The resource monitor sidecar is a separate Rust binary that upstream only
+  # builds in its electron-builder pipeline, not in `build:desktop`. The server
+  # checks this variable before any bundled location, and the desktop app's
+  # server child inherits it.
+  wrapperArgs =
+    lib.optionals (runtimePackages != [ ]) [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath runtimePackages)
+    ]
+    # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
+    ++ [
+      "--set-default"
+      "T3CODE_CLOUDFLARED_PATH"
+      (lib.getExe cloudflared)
+    ]
+    # Upstream has no setting to turn telemetry off, so opt out by default.
+    # https://github.com/pingdotgg/t3code/issues/1397
+    ++ [
+      "--set-default"
+      "T3CODE_TELEMETRY_ENABLED"
+      (lib.boolToString enableTelemetry)
+    ]
+    ++ lib.optionals enableResourceMonitor [
+      "--set-default"
+      "T3CODE_RESOURCE_MONITOR_PATH"
+      (lib.getExe t3code-resource-monitor)
+    ];
+
+in
+symlinkJoin {
+  pname = "t3code-cli";
+  inherit (t3code-unwrapped) version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [ t3code-unwrapped ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
+    wrapProgram "$out/bin/t3" ${lib.escapeShellArgs wrapperArgs}
+  '';
+
+  passthru = {
+    inherit wrapperArgs;
+    unwrapped = t3code-unwrapped;
+    resourceMonitor = t3code-resource-monitor;
+  }
+  // t3code-unwrapped.passthru;
+
+  meta = {
+    description = "Web-based agent harness control surface";
+    mainProgram = "t3";
+    inherit (t3code-unwrapped.meta)
+      homepage
+      downloadPage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/by-name/t3/t3code-cli/resource-monitor.nix b/pkgs/by-name/t3/t3code-cli/resource-monitor.nix
new file mode 100644
index 000000000000..021f6c2fb97a
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/resource-monitor.nix
@@ -0,0 +1,25 @@
+{
+  rustPlatform,
+  t3code-unwrapped,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "t3code-resource-monitor";
+  inherit (t3code-unwrapped) version src;
+
+  sourceRoot = "${t3code-unwrapped.src.name}/native/resource-monitor";
+
+  cargoHash = "sha256-5cmG2daM1bVOA23gjjoalbx0fEL1hmqV6WZov0sUZp8=";
+
+  meta = {
+    description = "Native resource diagnostics sidecar for T3 Code";
+    inherit (t3code-unwrapped.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+    mainProgram = "t3-resource-monitor";
+  };
+}
diff --git a/pkgs/by-name/t3/t3code-cli/unwrapped.nix b/pkgs/by-name/t3/t3code-cli/unwrapped.nix
new file mode 100644
index 000000000000..f7f252be8e45
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/unwrapped.nix
@@ -0,0 +1,230 @@
+{
+  cctools,
+  fetchFromGitHub,
+  enableDesktop ? false,
+  installShellFiles,
+  jq,
+  lib,
+  libicns,
+  libsecret,
+  makeBinaryWrapper,
+  nix-update,
+  node-gyp,
+  nodejs_26,
+  pkg-config,
+  python3,
+  spdx-license-list-data,
+  stdenv,
+  writeDarwinBundle,
+  writeShellScript,
+  xcbuild,
+  fetchPnpmDeps,
+  pnpm_12,
+  pnpmConfigHook,
+  pnpmBuildHook,
+  cacert,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
+    nodejs = nodejs_26;
+    pnpm = pnpm_12;
+    desktopIcon =
+      if stdenv.hostPlatform.isDarwin then
+        "assets/prod/black-macos-1024.png"
+      else
+        "assets/prod/black-universal-1024.png";
+
+  in
+  {
+    pname = "t3code-unwrapped";
+    version = "0.1.8";
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "pingdotgg";
+      repo = "t3code";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-QPZpT/1zm5sLIDw3AOzUCIrmOFPwUU8jP/q1A8GzLow=";
+    };
+
+    postPatch = ''
+      substituteInPlace apps/web/vite.config.ts \
+        --replace-fail 'const host = explicitHost || "localhost";' \
+                       'const host = explicitHost || "127.0.0.1";'
+
+      mkdir -p .generated/third-party-licenses/spdx/v3.28.0
+      cp ${spdx-license-list-data.json}/json/details/*.json \
+        .generated/third-party-licenses/spdx/v3.28.0
+    '';
+
+    nativeBuildInputs = [
+      installShellFiles
+      jq
+      makeBinaryWrapper
+      node-gyp
+      nodejs
+      python3
+      pnpmConfigHook
+      pnpmBuildHook
+      pnpm
+      cacert
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools.libtool
+      libicns
+      writeDarwinBundle
+      xcbuild
+    ];
+
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
+
+    pnpmWorkspaces = [
+      # `...` suffix is used to also include other workspace packages that are
+      # directly or indirectly depended on by the listed packages, such as
+      # `@t3tools/contracts` and `@t3tools/shared`.
+      "@t3tools/monorepo"
+      "t3..."
+      "@t3tools/desktop..."
+      "@t3tools/scripts..."
+    ];
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit pnpm;
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        pnpmWorkspaces
+        ;
+
+      fetcherVersion = 5;
+      hash = "sha256-ir2iMNpT5nA4ieTZT/7v5tawKH137DcfGFuzgxHfJjY=";
+    };
+
+    preBuild = ''
+      # pnpm otherwise detects the package version updates below as
+      # dependency drift and runs another install, including lifecycle scripts.
+      export pnpm_config_verify_deps_before_run=false
+
+      node scripts/update-release-package-versions.ts ${finalAttrs.version}
+
+      export npm_config_nodedir=${nodejs}
+      export ELECTRON_SKIP_BINARY_DOWNLOAD=1
+      # Exclude the `@t3tools/monorepo` workspace from the pending rebuild since
+      # `vp config` needs git
+      pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      ${if enableDesktop then "pnpm run build:desktop" else "pnpm exec vp run --filter t3 build"}
+      runHook postBuild
+    '';
+
+    postBuild = ''
+      pnpm vp cache clean
+    '';
+
+    # Many dependencies vendors many prebuilt native artifacts for non-host
+    # platforms, and some of those binaries are statically linked. Let fixup
+    # handle wrappers, shebangs, and stripping, but skip patchelf on the
+    # vendored tree.
+    dontPatchELF = true;
+    # The tmpdir audit hook also shells out to patchelf while scanning every
+    # vendored ELF for leaked build paths. That produces spurious warnings on
+    # some dependencies' static foreign-platform binaries.
+    noAuditTmpdir = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      # Reinstall runtime dependencies because --prod leaves previously installed
+      # build tools in node_modules/.pnpm.
+      rm -rf node_modules apps/server/node_modules${lib.optionalString enableDesktop " apps/desktop/node_modules"}
+      pnpm install --offline --prod --ignore-scripts --frozen-lockfile \
+        --filter t3${lib.optionalString enableDesktop " --filter @t3tools/desktop"}
+
+      mkdir --parents "$out"/libexec/t3code/apps/server
+      cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code
+      cp --recursive --no-preserve=mode apps/server/{node_modules,dist} "$out"/libexec/t3code/apps/server
+    ''
+    + lib.optionalString enableDesktop ''
+      mkdir --parents "$out"/libexec/t3code/apps/desktop
+      cp --recursive --no-preserve=mode \
+        apps/desktop/{node_modules,dist-electron} \
+        "$out"/libexec/t3code/apps/desktop
+
+      # Electron derives the app name, and with it the safeStorage keyring /
+      # Keychain identity, from `productName` or `name`. Use `t3code` like the
+      # official builds so encrypted data stays readable across rebrands.
+      jq '.name = "t3code" | del(.productName)' apps/desktop/package.json \
+        > "$out"/libexec/t3code/apps/desktop/package.json
+
+      mkdir --parents "$out"/libexec/t3code/apps/desktop/prod-resources
+      install --mode=444 ${desktopIcon} \
+        "$out"/libexec/t3code/apps/desktop/prod-resources/icon.png
+    ''
+    + lib.optionalString (enableDesktop && stdenv.hostPlatform.isLinux) ''
+      install -Dm755 \
+        native/browser-secret/build/${stdenv.hostPlatform.node.arch}/t3-browser-secret \
+        "$out"/libexec/t3code/apps/desktop/prod-resources/browser-secret/t3-browser-secret
+    ''
+    + ''
+
+      find "$out"/libexec/t3code \( -xtype l -o -name '*.map' \) -delete
+
+      makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
+        --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # node-pty tries to chmod this helper at runtime, but the Nix store is
+      # immutable by then.
+      find "$out"/libexec/t3code \
+        -path '*/node-pty/prebuilds/darwin-*/spawn-helper' \
+        -exec chmod 755 {} +
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      for shell in bash fish zsh; do
+        installShellCompletion --cmd t3 --"$shell" <("$out/bin/t3" --completions "$shell")
+      done
+    '';
+
+    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
+      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${stdenv.hostPlatform.node.arch}/pty.node; do
+        patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
+      done
+    '';
+
+    passthru = {
+      updateScript = writeShellScript "t3code-update" ''
+        set -eu
+        ${lib.getExe nix-update} t3code-cli.unwrapped --use-github-releases
+        ${lib.getExe nix-update} t3code-desktop.unwrapped --version=skip --no-src
+      '';
+    };
+
+    meta = {
+      description = "Minimal web GUI for coding agents";
+      homepage = "https://t3.codes";
+      downloadPage = "https://t3.codes/download";
+      changelog = "https://github.com/pingdotgg/t3code/releases/tag/${finalAttrs.src.tag}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        _0x4bs3nt
+        iamanaws
+        qweered
+      ];
+      inherit (nodejs.meta) platforms;
+    };
+  }
+)
diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
new file mode 100644
index 000000000000..ae41dc02adc0
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-desktop/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenv,
+  symlinkJoin,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  desktop-file-utils,
+  xdg-utils,
+  electron_44,
+  libicns,
+  writeDarwinBundle,
+  enableAzureDevOps ? false,
+  enableBitbucket ? false,
+  enableClaude ? false,
+  enableCodex ? true,
+  enableCursor ? false,
+  enableCursorCli ? false,
+  enableGitHub ? true,
+  enableGit ? true,
+  enableGitLab ? false,
+  enableJujutsu ? false,
+  enableOpencode ? false,
+  enableResourceMonitor ? true,
+  enableTelemetry ? false,
+  t3code-cli,
+}:
+
+let
+  appName = "T3 Code (Beta)";
+  electron = electron_44;
+  configuredCli = t3code-cli.override {
+    inherit
+      enableAzureDevOps
+      enableBitbucket
+      enableClaude
+      enableCodex
+      enableCursor
+      enableCursorCli
+      enableGitHub
+      enableGit
+      enableGitLab
+      enableJujutsu
+      enableOpencode
+      enableResourceMonitor
+      enableTelemetry
+      ;
+  };
+  t3code-unwrapped = configuredCli.unwrapped.override { enableDesktop = true; };
+  desktopIcon =
+    if stdenv.hostPlatform.isDarwin then
+      "${t3code-unwrapped.src}/assets/prod/black-macos-1024.png"
+    else
+      "${t3code-unwrapped.src}/assets/prod/black-universal-1024.png";
+
+  # symlinkJoin does not run the copyDesktopItems hook, so the entry is
+  # merged into `paths` instead.
+  desktopItem = makeDesktopItem {
+    name = "com.t3tools.T3Code";
+    desktopName = appName;
+    comment = "Desktop agent harness control surface";
+    exec = "t3code-desktop %U";
+    terminal = false;
+    icon = "t3code";
+    startupWMClass = "com.t3tools.T3Code";
+    categories = [ "Development" ];
+    mimeTypes = [ "x-scheme-handler/t3code" ];
+  };
+
+in
+symlinkJoin {
+  pname = "t3code-desktop";
+  inherit (t3code-unwrapped) version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [ t3code-unwrapped ] ++ lib.optionals stdenv.hostPlatform.isLinux [ desktopItem ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libicns
+    writeDarwinBundle
+  ];
+
+  # Both desktop and CLI expose t3. Keep the desktop's t3 wrapper in
+  # sync with the CLI's provider PATH and resource-monitor environment.
+  postBuild =
+    lib.optionalString (configuredCli.wrapperArgs != [ ]) ''
+      wrapProgram "$out/bin/t3" ${lib.escapeShellArgs configuredCli.wrapperArgs}
+    ''
+    + ''
+      makeWrapper ${lib.getExe electron} "$out/bin/t3code-desktop" \
+        --add-flags "$out/libexec/t3code/apps/desktop" \
+        --set T3CODE_SERVER_ROOT "$out/libexec/t3code" \
+        --inherit-argv0 ${lib.escapeShellArgs configuredCli.wrapperArgs} \
+        ${lib.optionalString stdenv.hostPlatform.isLinux ''
+          --set T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
+          --prefix PATH : ${
+            lib.escapeShellArg (
+              lib.makeBinPath [
+                desktop-file-utils
+                xdg-utils
+              ]
+            )
+          }
+        ''}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
+      png2icns \
+        "$out/Applications/${appName}.app/Contents/Resources/t3code.icns" \
+        ${desktopIcon}
+
+      # writeDarwinBundle is a shebangless bash script; run it explicitly via
+      # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
+      # It links the bundle executable against $out/bin/t3code-desktop, which
+      # the wrapper above must have created first.
+      ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
+        "$out" "${appName}" t3code-desktop t3code
+    ''
+    + ''
+      mkdir --parents \
+        "$out"/share/icons/hicolor/{1024x1024,scalable}/apps
+      install --mode=444 ${t3code-unwrapped.src}/assets/prod/black-universal-1024.png \
+        "$out"/share/icons/hicolor/1024x1024/apps/t3code.png
+      install --mode=444 ${t3code-unwrapped.src}/assets/prod/logo.svg \
+        "$out"/share/icons/hicolor/scalable/apps/t3code.svg
+    '';
+
+  passthru.unwrapped = t3code-unwrapped;
+
+  meta = {
+    description = "Desktop agent harness control surface";
+    mainProgram = "t3code-desktop";
+    inherit (t3code-unwrapped.meta)
+      homepage
+      downloadPage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
deleted file mode 100644
index 2391b3c2f315..000000000000
--- a/pkgs/by-name/t3/t3code/package.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  lib,
-  callPackage,
-  cloudflared,
-  symlinkJoin,
-  makeBinaryWrapper,
-  enableAzureDevOps ? false,
-  azure-cli,
-  azure-cli-extensions,
-  enableBitbucket ? false,
-  bitbucket-cli,
-  enableClaude ? false,
-  claude-code,
-  enableCodex ? true,
-  codex,
-  enableCursor ? false,
-  code-cursor,
-  enableCursorCli ? false,
-  cursor-cli,
-  enableGitHub ? true,
-  gh,
-  enableGit ? true,
-  git,
-  enableGitLab ? false,
-  glab,
-  enableJujutsu ? false,
-  jujutsu,
-  enableOpencode ? false,
-  opencode,
-  enableResourceMonitor ? true,
-  enableTelemetry ? false,
-  t3code-unwrapped ? callPackage ./unwrapped.nix { },
-  t3code-resource-monitor ? callPackage ./resource-monitor.nix { inherit t3code-unwrapped; },
-}:
-
-let
-  runtimePackages =
-    lib.optionals enableAzureDevOps [
-      (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
-    ]
-    ++ lib.optionals enableBitbucket [ bitbucket-cli ]
-    ++ lib.optionals enableClaude [ claude-code ]
-    ++ lib.optionals enableCodex [ codex ]
-    ++ lib.optionals enableCursor [ code-cursor ]
-    ++ lib.optionals enableCursorCli [ cursor-cli ]
-    ++ lib.optionals enableGitHub [ gh ]
-    ++ lib.optionals enableGit [ git ]
-    ++ lib.optionals enableGitLab [ glab ]
-    ++ lib.optionals enableJujutsu [ jujutsu ]
-    ++ lib.optionals enableOpencode [ opencode ];
-
-  # The resource monitor sidecar is a separate Rust binary that upstream only
-  # builds in its electron-builder pipeline, not in `build:desktop`. The server
-  # checks this variable before any bundled location, and the desktop app's
-  # server child inherits it.
-  wrapperArgs =
-    lib.optionals (runtimePackages != [ ]) [
-      "--prefix"
-      "PATH"
-      ":"
-      (lib.makeBinPath runtimePackages)
-    ]
-    # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
-    ++ [
-      "--set-default"
-      "T3CODE_CLOUDFLARED_PATH"
-      (lib.getExe cloudflared)
-    ]
-    # Upstream has no setting to turn telemetry off, so opt out by default.
-    # https://github.com/pingdotgg/t3code/issues/1397
-    ++ [
-      "--set-default"
-      "T3CODE_TELEMETRY_ENABLED"
-      (lib.boolToString enableTelemetry)
-    ]
-    ++ lib.optionals enableResourceMonitor [
-      "--set-default"
-      "T3CODE_RESOURCE_MONITOR_PATH"
-      (lib.getExe t3code-resource-monitor)
-    ];
-
-in
-symlinkJoin {
-  pname = "t3code";
-  inherit (t3code-unwrapped) version;
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  paths = [ t3code-unwrapped ];
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
-    for program in "$out/bin"/*; do
-      wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
-    done
-  '';
-
-  passthru = {
-    unwrapped = t3code-unwrapped;
-    resourceMonitor = t3code-resource-monitor;
-  }
-  // t3code-unwrapped.passthru;
-
-  meta = {
-    # Manually inherit so that pos works
-    inherit (t3code-unwrapped.meta)
-      description
-      homepage
-      downloadPage
-      changelog
-      license
-      maintainers
-      mainProgram
-      platforms
-      ;
-  };
-}
diff --git a/pkgs/by-name/t3/t3code/resource-monitor.nix b/pkgs/by-name/t3/t3code/resource-monitor.nix
deleted file mode 100644
index 021f6c2fb97a..000000000000
--- a/pkgs/by-name/t3/t3code/resource-monitor.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  rustPlatform,
-  t3code-unwrapped,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "t3code-resource-monitor";
-  inherit (t3code-unwrapped) version src;
-
-  sourceRoot = "${t3code-unwrapped.src.name}/native/resource-monitor";
-
-  cargoHash = "sha256-5cmG2daM1bVOA23gjjoalbx0fEL1hmqV6WZov0sUZp8=";
-
-  meta = {
-    description = "Native resource diagnostics sidecar for T3 Code";
-    inherit (t3code-unwrapped.meta)
-      homepage
-      changelog
-      license
-      maintainers
-      platforms
-      ;
-    mainProgram = "t3-resource-monitor";
-  };
-}
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
deleted file mode 100644
index 2c083c7fbc8f..000000000000
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ /dev/null
@@ -1,257 +0,0 @@
-{
-  cctools,
-  copyDesktopItems,
-  electron_44,
-  fetchFromGitHub,
-  installShellFiles,
-  jq,
-  lib,
-  libicns,
-  libsecret,
-  makeBinaryWrapper,
-  makeDesktopItem,
-  nix-update-script,
-  node-gyp,
-  nodejs_26,
-  pkg-config,
-  python3,
-  spdx-license-list-data,
-  stdenv,
-  writeDarwinBundle,
-  xcbuild,
-  fetchPnpmDeps,
-  pnpm_12,
-  pnpmConfigHook,
-  pnpmBuildHook,
-  cacert,
-}:
-
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    appName = "T3 Code (Beta)";
-    electron = electron_44;
-    # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
-    nodejs = nodejs_26;
-    pnpm = pnpm_12;
-    desktopIcon =
-      if stdenv.hostPlatform.isDarwin then
-        "assets/prod/black-macos-1024.png"
-      else
-        "assets/prod/black-universal-1024.png";
-
-  in
-  {
-    pname = "t3code-unwrapped";
-    version = "0.1.8";
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    src = fetchFromGitHub {
-      owner = "pingdotgg";
-      repo = "t3code";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-QPZpT/1zm5sLIDw3AOzUCIrmOFPwUU8jP/q1A8GzLow=";
-    };
-
-    postPatch = ''
-      substituteInPlace apps/web/vite.config.ts \
-        --replace-fail 'const host = explicitHost || "localhost";' \
-                       'const host = explicitHost || "127.0.0.1";'
-
-      mkdir -p .generated/third-party-licenses/spdx/v3.28.0
-      cp ${spdx-license-list-data.json}/json/details/*.json \
-        .generated/third-party-licenses/spdx/v3.28.0
-    '';
-
-    nativeBuildInputs = [
-      installShellFiles
-      jq
-      makeBinaryWrapper
-      node-gyp
-      nodejs
-      python3
-      pnpmConfigHook
-      pnpmBuildHook
-      pnpm
-      cacert
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      copyDesktopItems
-      pkg-config
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      cctools.libtool
-      libicns
-      writeDarwinBundle
-      xcbuild
-    ];
-
-    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
-
-    pnpmWorkspaces = [
-      # `...` suffix is used to also include other workspace packages that are
-      # directly or indirectly depended on by the listed packages, such as
-      # `@t3tools/contracts` and `@t3tools/shared`.
-      "@t3tools/monorepo"
-      "t3..."
-      "@t3tools/desktop..."
-      "@t3tools/scripts..."
-    ];
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit pnpm;
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        pnpmWorkspaces
-        ;
-
-      fetcherVersion = 5;
-      hash = "sha256-ir2iMNpT5nA4ieTZT/7v5tawKH137DcfGFuzgxHfJjY=";
-    };
-
-    preBuild = ''
-      # pnpm otherwise detects the package version updates below as
-      # dependency drift and runs another install, including lifecycle scripts.
-      export pnpm_config_verify_deps_before_run=false
-
-      node scripts/update-release-package-versions.ts ${finalAttrs.version}
-
-      export npm_config_nodedir=${nodejs}
-      export ELECTRON_SKIP_BINARY_DOWNLOAD=1
-      # Exclude the `@t3tools/monorepo` workspace from the pending rebuild since
-      # `vp config` needs git
-      pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'
-    '';
-
-    pnpmBuildScript = "build:desktop";
-
-    postBuild = ''
-      pnpm vp cache clean
-    '';
-
-    # Many dependencies vendors many prebuilt native artifacts for non-host
-    # platforms, and some of those binaries are statically linked. Let fixup
-    # handle wrappers, shebangs, and stripping, but skip patchelf on the
-    # vendored tree.
-    dontPatchELF = true;
-    # The tmpdir audit hook also shells out to patchelf while scanning every
-    # vendored ELF for leaked build paths. That produces spurious warnings on
-    # some dependencies' static foreign-platform binaries.
-    noAuditTmpdir = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir --parents "$out"/libexec/t3code/apps/desktop "$out"/libexec/t3code/apps/server
-      cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code
-      cp --recursive --no-preserve=mode apps/server/{node_modules,dist} "$out"/libexec/t3code/apps/server
-      cp --recursive --no-preserve=mode \
-        apps/desktop/{node_modules,dist-electron} \
-        "$out"/libexec/t3code/apps/desktop
-
-      # Electron derives the app name, and with it the safeStorage keyring /
-      # Keychain identity, from `productName` or `name`. Use `t3code` like the
-      # official builds so encrypted data stays readable across rebrands.
-      jq '.name = "t3code" | del(.productName)' apps/desktop/package.json \
-        > "$out"/libexec/t3code/apps/desktop/package.json
-
-      mkdir --parents "$out"/libexec/t3code/apps/desktop/prod-resources
-      install --mode=444 ${desktopIcon} \
-        "$out"/libexec/t3code/apps/desktop/prod-resources/icon.png
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm755 \
-        native/browser-secret/build/${stdenv.hostPlatform.node.arch}/t3-browser-secret \
-        "$out"/libexec/t3code/apps/desktop/prod-resources/browser-secret/t3-browser-secret
-    ''
-    + ''
-
-      find "$out"/libexec/t3code -xtype l -delete
-
-      makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
-        --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
-
-      makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
-        --add-flags "$out"/libexec/t3code/apps/desktop \
-        --inherit-argv0
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # node-pty tries to chmod this helper at runtime, but the Nix store is
-      # immutable by then.
-      find "$out"/libexec/t3code \
-        -path '*/node-pty/prebuilds/darwin-*/spawn-helper' \
-        -exec chmod 755 {} +
-
-      mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
-      png2icns \
-        "$out/Applications/${appName}.app/Contents/Resources/t3code.icns" \
-        ${desktopIcon}
-
-      # writeDarwinBundle is a shebangless bash script; run it explicitly via
-      # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
-      ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
-        "$out" "${appName}" t3code-desktop t3code
-    ''
-    + ''
-      mkdir --parents \
-        "$out"/share/icons/hicolor/{1024x1024,scalable}/apps
-      install --mode=444 ${desktopIcon} \
-        "$out"/share/icons/hicolor/1024x1024/apps/t3code.png
-      install --mode=444 assets/prod/logo.svg \
-        "$out"/share/icons/hicolor/scalable/apps/t3code.svg
-
-      runHook postInstall
-    '';
-
-    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      for shell in bash fish zsh; do
-        installShellCompletion --cmd t3 --"$shell" <("$out/bin/t3" --completions "$shell")
-      done
-    '';
-
-    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
-      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${stdenv.hostPlatform.node.arch}/pty.node; do
-        patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
-      done
-    '';
-
-    desktopItems = [
-      (makeDesktopItem {
-        name = "t3code";
-        desktopName = appName;
-        comment = "Minimal web GUI for coding agents";
-        exec = "t3code-desktop %U";
-        terminal = false;
-        icon = "t3code";
-        startupWMClass = "t3code";
-        categories = [ "Development" ];
-      })
-    ];
-
-    passthru = {
-      updateScript = nix-update-script {
-        attrPath = "t3code.unwrapped";
-        extraArgs = [ "--use-github-releases" ];
-      };
-    };
-
-    meta = {
-      description = "Minimal web GUI for coding agents";
-      homepage = "https://t3.codes";
-      downloadPage = "https://t3.codes/download";
-      changelog = "https://github.com/pingdotgg/t3code/releases/tag/${finalAttrs.src.tag}";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        _0x4bs3nt
-        iamanaws
-        qweered
-      ];
-      mainProgram = "t3code-desktop";
-      inherit (nodejs.meta) platforms;
-    };
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 714084d5fb76..41f17a593d02 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2732,6 +2732,7 @@ mapAliases {
   syrics = throw "'syrics' has been removed because it has been archived upstream 2026-02-22. Upstream suggests librelyrics as a replacement, which is not yet packaged in nixpkgs."; # Added 2026-10-23
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
+  t3code = warnAlias "'t3code' has been renamed to 't3code-desktop'" t3code-desktop; # Added 2026-08-30
   t-rex = throw "'t-rex' has been removed due to being broken in nixpkgs and the maintainer upstream replacing it with `bbox`. See <https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex>"; # Added 2026-11-15
   tabnine = throw "'tabnine' has been removed as its source is unavailable"; # Added 2026-10-03
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
