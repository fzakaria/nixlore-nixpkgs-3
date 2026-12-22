From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] t3code: split into t3code-cli and t3code-desktop
Date: Tue, 22 Dec 2026 07:12:34 +0000
Message-ID: <605884.patch.c39ea482b6a1@nixpkgs.nixlore.dev>
In-Reply-To: <605884@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884/commits/c39ea482b6a1423f4f62effaaef62f8103cf3fac
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: repparw <ubritos@gmail.com>
Assisted-by: Codex (GPT-6.3-Astra)
Assisted-by: Cursor (Claude Opus 5.6)
---
 pkgs/by-name/t3/t3code-cli/browser-test.nix   |  51 +++
 pkgs/by-name/t3/t3code-cli/package.nix        | 146 ++++++++
 .../t3/t3code-cli/resource-monitor.nix        |  35 ++
 pkgs/by-name/t3/t3code-cli/unwrapped.nix      | 208 +++++++++++
 .../t3/t3code-cli/use-system-browser.patch    |  47 +++
 .../t3/t3code-desktop/capture-helper.nix      |  47 +++
 pkgs/by-name/t3/t3code-desktop/package.nix    |  69 ++++
 pkgs/by-name/t3/t3code-desktop/unwrapped.nix  | 244 +++++++++++++
 pkgs/by-name/t3/t3code/browser-test.nix       |  51 ---
 pkgs/by-name/t3/t3code/capture-helper.nix     |  47 ---
 pkgs/by-name/t3/t3code/package.nix            | 148 --------
 pkgs/by-name/t3/t3code/resource-monitor.nix   |  35 --
 pkgs/by-name/t3/t3code/unwrapped.nix          | 338 ------------------
 .../t3/t3code/use-system-browser.patch        |  47 ---
 pkgs/top-level/aliases.nix                    |   1 +
 15 files changed, 848 insertions(+), 666 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code-cli/browser-test.nix
 create mode 100644 pkgs/by-name/t3/t3code-cli/package.nix
 create mode 100644 pkgs/by-name/t3/t3code-cli/resource-monitor.nix
 create mode 100644 pkgs/by-name/t3/t3code-cli/unwrapped.nix
 create mode 100644 pkgs/by-name/t3/t3code-cli/use-system-browser.patch
 create mode 100644 pkgs/by-name/t3/t3code-desktop/capture-helper.nix
 create mode 100644 pkgs/by-name/t3/t3code-desktop/package.nix
 create mode 100644 pkgs/by-name/t3/t3code-desktop/unwrapped.nix
 delete mode 100644 pkgs/by-name/t3/t3code/browser-test.nix
 delete mode 100644 pkgs/by-name/t3/t3code/capture-helper.nix
 delete mode 100644 pkgs/by-name/t3/t3code/package.nix
 delete mode 100644 pkgs/by-name/t3/t3code/resource-monitor.nix
 delete mode 100644 pkgs/by-name/t3/t3code/unwrapped.nix
 delete mode 100644 pkgs/by-name/t3/t3code/use-system-browser.patch

diff --git a/pkgs/by-name/t3/t3code-cli/browser-test.nix b/pkgs/by-name/t3/t3code-cli/browser-test.nix
new file mode 100644
index 000000000000..f53369513f97
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/browser-test.nix
@@ -0,0 +1,51 @@
+{
+  browser,
+  lib,
+  t3code,
+  testers,
+  writeShellScript,
+}:
+let
+  staleBrowser = writeShellScript "stale-t3code-browser" ''
+    touch /tmp/stale-browser-executed
+    echo 'error while loading shared libraries: libstale-browser.so' >&2
+    exit 127
+  '';
+in
+testers.runNixOSTest {
+  name = "t3code-browser";
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ t3code ];
+      users.users.browser.isNormalUser = true;
+      fonts.fontconfig.enable = true;
+      fonts.packages = [ pkgs.dejavu_fonts ];
+    };
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("setup recognizes the browser with an empty cache"):
+        output = machine.succeed("runuser -u browser -- t3 browser setup")
+        assert "This host is ready for T3's browser." in output
+
+    with subtest("setup ignores stale downloaded browsers"):
+        machine.succeed(
+            "install -D -m755 ${staleBrowser} "
+            "/home/browser/.t3/tools/chrome-headless-shell/linux64/old/chrome-headless-shell"
+        )
+        output = machine.succeed("runuser -u browser -- t3 browser setup")
+        assert "This host is ready for T3's browser." in output
+        machine.fail("test -e /tmp/stale-browser-executed")
+
+    with subtest("the browser renders with its sandbox enabled"):
+        output = machine.succeed(
+            "runuser -u browser -- timeout 30s ${lib.getExe browser} "
+            "--headless=new --disable-gpu --screenshot=/tmp/browser.png --dump-dom "
+            "'data:text/html,<h1>t3code-browser-ok</h1>'"
+        )
+        assert "t3code-browser-ok" in output
+        machine.succeed("test -s /tmp/browser.png")
+  '';
+}
diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
new file mode 100644
index 000000000000..28f21ad50b2f
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/package.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  chromium,
+  cloudflared,
+  symlinkJoin,
+  makeBinaryWrapper,
+  xdg-utils,
+  enableAzureDevOps ? false,
+  azure-cli,
+  azure-cli-extensions,
+  browser ?
+    if
+      lib.elem stdenv.hostPlatform.system [
+        "x86_64-linux"
+        "aarch64-linux"
+      ]
+    then
+      chromium
+    else
+      null,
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
+  withBrowser = browser != null;
+  browserAppArmorPath =
+    if browser ? browser then "${browser.browser}/libexec/chromium/chromium" else lib.getExe browser;
+
+  runtimePackages =
+    lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ]
+    ++ lib.optionals enableAzureDevOps [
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
+  wrapperArgs =
+    lib.optionals (runtimePackages != [ ]) [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath runtimePackages)
+    ]
+    ++ [
+      # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
+      "--set-default"
+      "T3CODE_CLOUDFLARED_PATH"
+      (lib.getExe cloudflared)
+      # Opt out by default until upstream provides a setting.
+      # https://github.com/pingdotgg/t3code/issues/1397
+      "--set-default"
+      "T3CODE_TELEMETRY_ENABLED"
+      (lib.boolToString enableTelemetry)
+    ]
+    # Both launchers use the separately built resource monitor.
+    ++ lib.optionals enableResourceMonitor [
+      "--set-default"
+      "T3CODE_RESOURCE_MONITOR_PATH"
+      (lib.getExe t3code-resource-monitor)
+    ]
+    ++ lib.optionals withBrowser [
+      "--set-default"
+      "T3CODE_BROWSER_PATH"
+      (lib.getExe browser)
+      "--set-default"
+      "T3CODE_BROWSER_APPARMOR_PATH"
+      browserAppArmorPath
+    ];
+
+in
+symlinkJoin (finalAttrs: {
+  pname = "t3code-cli";
+  inherit (t3code-unwrapped) version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [ t3code-unwrapped ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = ''
+    wrapProgram "$out/bin/t3" ${lib.escapeShellArgs wrapperArgs}
+  '';
+
+  passthru = {
+    inherit runtimePackages wrapperArgs;
+    inherit (t3code-unwrapped) updateScript;
+    unwrapped = t3code-unwrapped;
+    resourceMonitor = t3code-resource-monitor;
+  }
+  // lib.optionalAttrs withBrowser {
+    inherit browser;
+    tests.browser = callPackage ./browser-test.nix {
+      inherit browser;
+      t3code = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    # Manually inherit so that pos works
+    inherit (t3code-unwrapped.meta)
+      description
+      homepage
+      downloadPage
+      changelog
+      license
+      sourceProvenance
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+})
diff --git a/pkgs/by-name/t3/t3code-cli/resource-monitor.nix b/pkgs/by-name/t3/t3code-cli/resource-monitor.nix
new file mode 100644
index 000000000000..9260563417f2
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/resource-monitor.nix
@@ -0,0 +1,35 @@
+{
+  darwin,
+  lib,
+  linkFarm,
+  ps,
+  rustPlatform,
+  stdenv,
+  t3code-unwrapped,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "t3code-resource-monitor";
+  inherit (t3code-unwrapped) version src;
+
+  sourceRoot = "${t3code-unwrapped.src.name}/native/resource-monitor";
+
+  cargoHash = "sha256-QartZALjE2BxgfKcV3CJjtG6oSNE/Vcbz2ESx1UrRbk=";
+
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    ps
+    (linkFarm "bsd-date" { "bin/date" = lib.getExe' darwin.shell_cmds "date"; })
+  ];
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
index 000000000000..32c0fb1f929b
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/unwrapped.nix
@@ -0,0 +1,208 @@
+{
+  autoPatchelfHook,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs_26,
+  stdenv,
+  vulkan-loader,
+  fetchPnpmDeps,
+  pnpm_12,
+  pnpmConfigHook,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    nodeArch = stdenv.hostPlatform.node.arch;
+    nodePlatform = stdenv.hostPlatform.node.platform;
+    # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
+    nodejs = nodejs_26;
+    pnpm = pnpm_12;
+  in
+  {
+    pname = "t3code-cli-unwrapped";
+    version = "0.1.17";
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "pingdotgg";
+      repo = "t3code";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-S9Rq49GulW3bryT66IfT1wvAtw5zswnT8JvfPwgxazM=";
+    };
+
+    patches = lib.optional stdenv.hostPlatform.isLinux ./use-system-browser.patch;
+
+    postPatch = ''
+      # The public identifiers are baked into the web client at build time.
+      cp .env.example .env
+    '';
+
+    nativeBuildInputs = [
+      installShellFiles
+      makeBinaryWrapper
+      nodejs
+      pnpmConfigHook
+      pnpm
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      stdenv.cc.cc.lib
+      vulkan-loader
+    ];
+
+    pnpmWorkspaces = [
+      # `...` suffix is used to also include other workspace packages that are
+      # directly or indirectly depended on by the listed packages, such as
+      # `@t3tools/contracts` and `@t3tools/shared`.
+      "@t3tools/monorepo"
+      "t3..."
+      # The web UI generates license notices for the desktop app too.
+      "@t3tools/desktop..."
+      "@t3tools/scripts..."
+    ];
+
+    # pnpm <12.20 misses the undici catalog override in frozen installs.
+    prePnpmInstall = ''
+      substituteInPlace apps/server/package.json \
+        --replace-fail '"undici": "catalog:"' '"undici": "8.12.4"'
+    '';
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit pnpm;
+      inherit (finalAttrs)
+        version
+        src
+        pnpmWorkspaces
+        prePnpmInstall
+        ;
+
+      # Both builds use the same offline store.
+      pname = "t3code-unwrapped";
+      fetcherVersion = 5;
+      hash = "sha256-/OnlJ15FHNm53qjSpTW5l8007olKp5cAuJ18dk6VAzI=";
+    };
+
+    # Don't let pnpm reinstall dependencies after the version update.
+    env.pnpm_config_verify_deps_before_run = "false";
+
+    preBuild = ''
+      node scripts/update-release-package-versions.ts ${finalAttrs.version}
+
+      # pnpmConfigHook only patches root node_modules. Workspace shims must also
+      # use Nix's shell: macOS /bin/sh breaks pnpm's sandbox helper lookup.
+      patchShebangs apps/*/node_modules packages/*/node_modules scripts/node_modules
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm exec vp run --filter t3 build
+      runHook postBuild
+    '';
+
+    # Some npm packages ship musl and glibc binaries together.
+    autoPatchelfIgnoreMissingDeps = [ "libc.musl-*.so.*" ];
+
+    # Speech backends load sibling libraries relative to their own directory.
+    autoPatchelfFlags = [ "--preserve-origin" ];
+
+    installPhase = ''
+      runHook preInstall
+
+      # Reinstall runtime dependencies because --prod leaves previously installed
+      # build tools in node_modules/.pnpm.
+      rm -rf node_modules apps/{server,desktop}/node_modules
+      pnpm install --offline --prod --ignore-scripts --frozen-lockfile \
+        --filter t3
+
+      # Keep only the native binaries for this platform.
+      rm -rf apps/server/node_modules/node-pty/third_party/conpty
+      find node_modules -type d -path '*/prebuilds/*' \
+        ! -path '*/prebuilds/${nodePlatform}-${nodeArch}*' -prune -exec rm -r {} +
+      find apps/server/node_modules/onnxruntime-node/bin/napi-v6 -mindepth 2 -maxdepth 2 \
+        ! -path '*/${nodePlatform}/${nodeArch}' -exec rm -r {} +
+
+      mkdir -p "$out/libexec/t3code"
+      cp -r --parents \
+        node_modules apps/server/{node_modules,dist} \
+        "$out/libexec/t3code"
+
+      # Drop dangling workspace links and exclude source maps like upstream.
+      find "$out/libexec/t3code" \( -xtype l -o -name '*.map' \) -delete
+
+      makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
+        --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # ONNX ships a second copy under the full version number.
+      onnx="$out/libexec/t3code/apps/server/node_modules/onnxruntime-node/bin/napi-v6/darwin/${nodeArch}"
+      if [[ -f "$onnx/libonnxruntime.1.dylib" && ! -L "$onnx/libonnxruntime.1.dylib" ]]; then
+        rm -f "$onnx"/libonnxruntime.1.*.*.dylib
+      fi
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
+    preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Load Vulkan with Koffi so Read Aloud's downloaded plugin can find it.
+      patchelf --add-needed libvulkan.so.1 \
+        "$out/libexec/t3code/node_modules/.pnpm/node_modules/@koromix/koffi-linux-${nodeArch}/linux_${nodeArch}/koffi.node"
+    '';
+
+    doInstallCheck = stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      cd "$out/libexec/t3code/apps/server"
+      node --input-type=module -e '
+        import "onnxruntime-node";
+        import { getAvailableBackends } from "transcribe-cpp";
+        if (!getAvailableBackends().some(backend => backend.kind === "cpu")) {
+          throw new Error("Native speech CPU backend is unavailable");
+        }
+      '
+
+      runHook postInstallCheck
+    '';
+
+    passthru = {
+      inherit nodejs pnpm;
+      updateScript = nix-update-script {
+        attrPath = "t3code-cli.unwrapped";
+        extraArgs = [ "--use-github-releases" ];
+      };
+    };
+
+    meta = {
+      description = "Command-line interface and web UI for T3 Code";
+      homepage = "https://t3.codes";
+      downloadPage = "https://t3.codes/download";
+      changelog = "https://github.com/pingdotgg/t3code/releases/tag/${finalAttrs.src.tag}";
+      license = lib.licenses.mit;
+      sourceProvenance = with lib.sourceTypes; [
+        fromSource
+        binaryNativeCode # Native Node.js modules
+        binaryBytecode # WebAssembly
+      ];
+      maintainers = with lib.maintainers; [
+        _0x4bs3nt
+        iamanaws
+        qweered
+      ];
+      mainProgram = "t3";
+      inherit (nodejs.meta) platforms;
+    };
+  }
+)
diff --git a/pkgs/by-name/t3/t3code-cli/use-system-browser.patch b/pkgs/by-name/t3/t3code-cli/use-system-browser.patch
new file mode 100644
index 000000000000..0fdfcdd6ec64
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/use-system-browser.patch
@@ -0,0 +1,47 @@
+Use the browser selected by the Nix wrapper for previews and setup.
+Keep the upstream defaults when no browser is configured.
+
+--- a/apps/server/src/cli/browser.ts
++++ b/apps/server/src/cli/browser.ts
+@@ -170,4 +170,6 @@
+           : "";
+-      const browser = yield* installedBrowser(baseDirPath);
++      const browser = env.T3CODE_BROWSER_PATH
++        ? Option.some(env.T3CODE_BROWSER_PATH)
++        : yield* installedBrowser(baseDirPath);
+       const missing = Option.isSome(browser)
+         ? yield* PreviewBrowserHost.missingLibraries(browser.value)
+--- a/apps/server/src/preview/PreviewBrowser.ts
++++ b/apps/server/src/preview/PreviewBrowser.ts
+@@ -184,5 +184,6 @@
+
+   const installedExecutable = (release: PreviewBrowserRelease) => {
+-    const executable = path.join(installRoot, release.version, executableName);
++    const executable =
++      process.env.T3CODE_BROWSER_PATH || path.join(installRoot, release.version, executableName);
+     return fs.stat(executable).pipe(
+       Effect.map((info) =>
+--- a/apps/server/src/preview/PreviewBrowserHost.ts
++++ b/apps/server/src/preview/PreviewBrowserHost.ts
+@@ -17,5 +17,9 @@
+ /** Set on Ubuntu 23.10+: unprivileged user namespaces need an AppArmor profile. */
+ const USERNS_RESTRICTION = "/proc/sys/kernel/apparmor_restrict_unprivileged_userns";
+-export const APPARMOR_PROFILE_PATH = "/etc/apparmor.d/t3-chrome-headless-shell";
++// Give each browser in /nix/store its own profile.
++const browserPath = process.env.T3CODE_BROWSER_APPARMOR_PATH;
++const profileName = browserPath ? `t3-nix-${browserPath.split("/")[3]}` : "t3-chrome-headless-shell";
++const profileTarget = browserPath ?? "/**/tools/chrome-headless-shell/*/*/chrome-headless-shell";
++export const APPARMOR_PROFILE_PATH = `/etc/apparmor.d/${profileName}`;
+
+ /** Match Ubuntu's Chrome profile; unconfined adds nothing beyond userns. */
+@@ -24,8 +28,8 @@
+ include <tunables/global>
+
+-profile t3-chrome-headless-shell /**/tools/chrome-headless-shell/*/*/chrome-headless-shell flags=(unconfined) {
++profile ${profileName} ${profileTarget} flags=(unconfined) {
+   userns,
+
+-  include if exists <local/t3-chrome-headless-shell>
++  include if exists <local/${profileName}>
+ }
+ `;
diff --git a/pkgs/by-name/t3/t3code-desktop/capture-helper.nix b/pkgs/by-name/t3/t3code-desktop/capture-helper.nix
new file mode 100644
index 000000000000..8d4c105a2352
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-desktop/capture-helper.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  wayland,
+  dbus,
+  backend,
+  src,
+  version,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "t3code-${backend}-snap-shot";
+  inherit src version;
+
+  sourceRoot = "${src.name}/native/${backend}-snap-shot";
+  cargoHash =
+    {
+      kde = "sha256-ZbetrRAvnNLLS51IwR9xLb1NhnpFQB4J1ahn4CthJy0=";
+      hyprland = "sha256-oki1DAzUJ/8YIFhaJlw2wOukiQMcAaexdJqxDcFXFW4=";
+    }
+    .${backend};
+
+  nativeBuildInputs = lib.optionals (backend == "hyprland") [ pkg-config ];
+  buildInputs = lib.optionals (backend == "hyprland") [ wayland ];
+  nativeCheckInputs = lib.optionals (backend == "kde") [ dbus ];
+
+  postPatch = lib.optionalString (backend == "kde") ''
+    # The tests start a private bus; /etc/dbus-1 is absent in the sandbox.
+    substituteInPlace src/transport_tests.rs \
+      --replace-fail '"--session"' '"--config-file=${dbus}/share/dbus-1/session.conf"'
+  '';
+
+  postInstall = lib.optionalString (backend == "hyprland") ''
+    # The protocol XML files contain the notices required for redistribution.
+    mkdir -p "$out/share/t3code/hyprland-capture"
+    cp -r protocols "$out/share/t3code/hyprland-capture/"
+  '';
+
+  meta = {
+    description = "Native ${backend} window capture helper for T3 Code";
+    homepage = "https://github.com/pingdotgg/t3code";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "t3-${backend}-snap-shot";
+  };
+}
diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
new file mode 100644
index 000000000000..3bff13f9091d
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-desktop/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  symlinkJoin,
+  makeBinaryWrapper,
+  t3code-cli,
+  t3code-unwrapped ? callPackage ./unwrapped.nix { cli = t3code-cli.unwrapped; },
+  ...
+}@args:
+
+let
+  # Forward provider and browser overrides to the bundled CLI.
+  cli = t3code-cli.override (
+    removeAttrs args [
+      "t3code-cli"
+      "t3code-unwrapped"
+    ]
+  );
+  inherit (t3code-unwrapped) appName;
+in
+symlinkJoin {
+  pname = "t3code-desktop";
+  inherit (t3code-unwrapped) version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [
+    cli
+    t3code-unwrapped
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = ''
+    wrapProgram "$out/bin/t3code-desktop" ${lib.escapeShellArgs cli.wrapperArgs} \
+      --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ln -sfn "$out/bin/t3code-desktop" "$out/Applications/${appName}.app/Contents/MacOS/${appName}"
+  '';
+
+  passthru =
+    removeAttrs cli.passthru [
+      "wrapperArgs"
+      "updateScript"
+    ]
+    // {
+      inherit (t3code-unwrapped) captureHelpers;
+      unwrapped = t3code-unwrapped;
+    };
+
+  meta = {
+    # Prefer the standalone CLI when both packages are installed.
+    priority = 6;
+    inherit (t3code-unwrapped.meta)
+      description
+      homepage
+      downloadPage
+      changelog
+      license
+      sourceProvenance
+      maintainers
+      mainProgram
+      mainDarwinApp
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/by-name/t3/t3code-desktop/unwrapped.nix b/pkgs/by-name/t3/t3code-desktop/unwrapped.nix
new file mode 100644
index 000000000000..bc48487d732f
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-desktop/unwrapped.nix
@@ -0,0 +1,244 @@
+{
+  autoPatchelfHook,
+  callPackage,
+  cctools,
+  cli,
+  copyDesktopItems,
+  electron_44,
+  jq,
+  lib,
+  libicns,
+  libsecret,
+  libxkbcommon,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  pkg-config,
+  stdenv,
+  swift,
+  writeDarwinBundle,
+  xcbuild,
+  pnpmConfigHook,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    appName = "T3 Code (Beta)";
+    nodeArch = stdenv.hostPlatform.node.arch;
+    electron = electron_44;
+    captureHelpers = lib.genAttrs [ "kde" "hyprland" ] (
+      backend:
+      callPackage ./capture-helper.nix {
+        inherit backend;
+        inherit (finalAttrs) src version;
+      }
+    );
+    desktopIcon =
+      if stdenv.hostPlatform.isDarwin then
+        "assets/prod/black-macos-1024.png"
+      else
+        "assets/prod/black-universal-1024.png";
+
+  in
+  {
+    pname = "t3code-desktop-unwrapped";
+    inherit (cli)
+      version
+      src
+      postPatch
+      pnpmDeps
+      prePnpmInstall
+      preBuild
+      ;
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      jq
+      makeBinaryWrapper
+      cli.nodejs
+      pnpmConfigHook
+      cli.pnpm
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
+      copyDesktopItems
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools.libtool
+      libicns
+      swift
+      writeDarwinBundle
+      xcbuild
+    ];
+
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      libsecret
+      libxkbcommon
+      stdenv.cc.cc.lib
+    ];
+
+    pnpmWorkspaces = [
+      "@t3tools/monorepo"
+      "@t3tools/desktop..."
+      "@t3tools/scripts..."
+    ];
+
+    env.pnpm_config_verify_deps_before_run = "false";
+
+    buildPhase = ''
+      runHook preBuild
+      # The CLI already provides the server and web UI.
+      pnpm exec vp run --filter @t3tools/desktop --ignore-depends-on build
+      runHook postBuild
+    '';
+
+    autoPatchelfIgnoreMissingDeps = [ "libc.musl-*.so.*" ];
+
+    # Generate the bundle while the packaging scripts still have their dependencies.
+    preInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
+      png2icns \
+        "$out/Applications/${appName}.app/Contents/Resources/t3code.icns" \
+        ${desktopIcon}
+
+      # writeDarwinBundle is a shebangless bash script; run it explicitly via
+      # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
+      ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
+        "$out" "${appName}" t3code-desktop t3code
+
+      # Import upstream's usage descriptions without running its packaging CLI.
+      pnpm --dir scripts exec node --input-type=module - \
+        "$out/Applications/${appName}.app/Contents/Info.plist" <<'EOF'
+      import { readFileSync, writeFileSync } from "node:fs";
+      import { Effect, Path } from "effect";
+      import plist from "plist";
+      import { createBuildConfig } from "./build-desktop-artifact.ts";
+
+      const config = createBuildConfig("mac", "dir", "${finalAttrs.version}", false, false);
+      const { mac } = await Effect.runPromise(Effect.provide(config, Path.layer));
+      const file = process.argv[2];
+      const info = plist.parse(readFileSync(file, "utf8"));
+      for (const [key, value] of Object.entries(mac.extendInfo)) {
+        if (/^NS.*UsageDescription$/.test(key)) info[key] = value;
+      }
+      writeFileSync(file, plist.build(info));
+      EOF
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      # Reinstall runtime dependencies because --prod leaves previously installed
+      # build tools in node_modules/.pnpm.
+      rm -rf node_modules apps/desktop/node_modules
+      pnpm install --offline --prod --ignore-scripts --frozen-lockfile --filter @t3tools/desktop
+
+      mkdir -p "$out/libexec/t3code-desktop"
+      cp -r --parents node_modules apps/desktop/{node_modules,dist-electron} "$out/libexec/t3code-desktop"
+      find "$out/libexec/t3code-desktop" \( -xtype l -o -name '*.map' \) -delete
+
+      # Shared Electron looks for the server next to the desktop workspace.
+      ln -s ${cli}/libexec/t3code/apps/server "$out/libexec/t3code-desktop/apps/server"
+
+      # Electron derives the app name, and with it the safeStorage keyring /
+      # Keychain identity, from `productName` or `name`. Use `t3code` like the
+      # official builds so encrypted data stays readable across rebrands.
+      jq '.name = "t3code" | del(.productName)' apps/desktop/package.json \
+        > "$out"/libexec/t3code-desktop/apps/desktop/package.json
+
+      install -Dm444 ${desktopIcon} \
+        "$out"/libexec/t3code-desktop/apps/desktop/prod-resources/icon.png
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm755 \
+        native/browser-secret/build/${nodeArch}/t3-browser-secret \
+        "$out"/libexec/t3code-desktop/apps/desktop/prod-resources/browser-secret/t3-browser-secret
+
+      # Shared Electron uses the unpackaged resource paths in DesktopSnapShot.
+      while IFS= read -r file; do
+        install -Dm444 "apps/desktop/gnome-extension/$file" \
+          "$out/libexec/t3code-desktop/apps/desktop/gnome-extension/$file"
+      done < <(jq -r '.files[]' apps/desktop/gnome-extension/bundle.json)
+
+      # The setup code rejects symlinks, including for bundled helpers.
+      install -Dm755 ${lib.getExe captureHelpers.kde} \
+        "$out/libexec/t3code-desktop/native/kde-snap-shot/target/release/t3-kde-snap-shot"
+      install -Dm755 ${lib.getExe captureHelpers.hyprland} \
+        "$out/libexec/t3code-desktop/native/hyprland-snap-shot/target/release/t3-hyprland-snap-shot"
+      cp -r ${captureHelpers.hyprland}/share/t3code/hyprland-capture/protocols \
+        "$out/libexec/t3code-desktop/native/hyprland-snap-shot/"
+    ''
+    + ''
+      makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
+        --add-flags "$out"/libexec/t3code-desktop/apps/desktop \
+        --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
+        --inherit-argv0
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Shared Electron looks for the Apple Speech helper in the source tree layout.
+      helper=native/apple-speech/build/${nodeArch}/t3-apple-speech
+      install -Dm755 "$helper" "$out/libexec/t3code-desktop/$helper"
+    ''
+    + ''
+      install -Dm444 ${desktopIcon} \
+        "$out"/share/icons/hicolor/1024x1024/apps/t3code.png
+      install -Dm444 assets/prod/logo.svg \
+        "$out"/share/icons/hicolor/scalable/apps/t3code.svg
+
+      runHook postInstall
+    '';
+
+    doInstallCheck = stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      # Electron can expose missing C++ dependencies that standalone Node masks.
+      cd "$out/libexec/t3code-desktop/apps/server"
+      ELECTRON_RUN_AS_NODE=1 ${lib.getExe electron} --input-type=module -e '
+        import "onnxruntime-node";
+        import { getAvailableBackends } from "transcribe-cpp";
+        if (!getAvailableBackends().some(backend => backend.kind === "cpu")) {
+          throw new Error("Native speech CPU backend is unavailable");
+        }
+      '
+
+      runHook postInstallCheck
+    '';
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "t3code";
+        desktopName = appName;
+        comment = "Minimal web GUI for coding agents";
+        exec = "t3code-desktop %U";
+        terminal = false;
+        icon = "t3code";
+        startupNotify = true;
+        startupWMClass = "com.t3tools.T3Code";
+        categories = [ "Development" ];
+        mimeTypes = [ "x-scheme-handler/t3code" ];
+      })
+    ];
+
+    passthru = {
+      inherit appName captureHelpers;
+    };
+
+    meta = {
+      description = "Minimal web GUI for coding agents";
+      inherit (cli.meta)
+        homepage
+        downloadPage
+        changelog
+        license
+        sourceProvenance
+        maintainers
+        platforms
+        ;
+      mainProgram = "t3code-desktop";
+      mainDarwinApp = "${appName}.app";
+    };
+  }
+)
diff --git a/pkgs/by-name/t3/t3code/browser-test.nix b/pkgs/by-name/t3/t3code/browser-test.nix
deleted file mode 100644
index f53369513f97..000000000000
--- a/pkgs/by-name/t3/t3code/browser-test.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  browser,
-  lib,
-  t3code,
-  testers,
-  writeShellScript,
-}:
-let
-  staleBrowser = writeShellScript "stale-t3code-browser" ''
-    touch /tmp/stale-browser-executed
-    echo 'error while loading shared libraries: libstale-browser.so' >&2
-    exit 127
-  '';
-in
-testers.runNixOSTest {
-  name = "t3code-browser";
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = [ t3code ];
-      users.users.browser.isNormalUser = true;
-      fonts.fontconfig.enable = true;
-      fonts.packages = [ pkgs.dejavu_fonts ];
-    };
-  testScript = ''
-    machine.start()
-    machine.wait_for_unit("multi-user.target")
-
-    with subtest("setup recognizes the browser with an empty cache"):
-        output = machine.succeed("runuser -u browser -- t3 browser setup")
-        assert "This host is ready for T3's browser." in output
-
-    with subtest("setup ignores stale downloaded browsers"):
-        machine.succeed(
-            "install -D -m755 ${staleBrowser} "
-            "/home/browser/.t3/tools/chrome-headless-shell/linux64/old/chrome-headless-shell"
-        )
-        output = machine.succeed("runuser -u browser -- t3 browser setup")
-        assert "This host is ready for T3's browser." in output
-        machine.fail("test -e /tmp/stale-browser-executed")
-
-    with subtest("the browser renders with its sandbox enabled"):
-        output = machine.succeed(
-            "runuser -u browser -- timeout 30s ${lib.getExe browser} "
-            "--headless=new --disable-gpu --screenshot=/tmp/browser.png --dump-dom "
-            "'data:text/html,<h1>t3code-browser-ok</h1>'"
-        )
-        assert "t3code-browser-ok" in output
-        machine.succeed("test -s /tmp/browser.png")
-  '';
-}
diff --git a/pkgs/by-name/t3/t3code/capture-helper.nix b/pkgs/by-name/t3/t3code/capture-helper.nix
deleted file mode 100644
index 8d4c105a2352..000000000000
--- a/pkgs/by-name/t3/t3code/capture-helper.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  pkg-config,
-  wayland,
-  dbus,
-  backend,
-  src,
-  version,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "t3code-${backend}-snap-shot";
-  inherit src version;
-
-  sourceRoot = "${src.name}/native/${backend}-snap-shot";
-  cargoHash =
-    {
-      kde = "sha256-ZbetrRAvnNLLS51IwR9xLb1NhnpFQB4J1ahn4CthJy0=";
-      hyprland = "sha256-oki1DAzUJ/8YIFhaJlw2wOukiQMcAaexdJqxDcFXFW4=";
-    }
-    .${backend};
-
-  nativeBuildInputs = lib.optionals (backend == "hyprland") [ pkg-config ];
-  buildInputs = lib.optionals (backend == "hyprland") [ wayland ];
-  nativeCheckInputs = lib.optionals (backend == "kde") [ dbus ];
-
-  postPatch = lib.optionalString (backend == "kde") ''
-    # The tests start a private bus; /etc/dbus-1 is absent in the sandbox.
-    substituteInPlace src/transport_tests.rs \
-      --replace-fail '"--session"' '"--config-file=${dbus}/share/dbus-1/session.conf"'
-  '';
-
-  postInstall = lib.optionalString (backend == "hyprland") ''
-    # The protocol XML files contain the notices required for redistribution.
-    mkdir -p "$out/share/t3code/hyprland-capture"
-    cp -r protocols "$out/share/t3code/hyprland-capture/"
-  '';
-
-  meta = {
-    description = "Native ${backend} window capture helper for T3 Code";
-    homepage = "https://github.com/pingdotgg/t3code";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "t3-${backend}-snap-shot";
-  };
-}
diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
deleted file mode 100644
index 6a3285caa862..000000000000
--- a/pkgs/by-name/t3/t3code/package.nix
+++ /dev/null
@@ -1,148 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  chromium,
-  cloudflared,
-  symlinkJoin,
-  makeBinaryWrapper,
-  xdg-utils,
-  enableAzureDevOps ? false,
-  azure-cli,
-  azure-cli-extensions,
-  browser ?
-    if
-      lib.elem stdenv.hostPlatform.system [
-        "x86_64-linux"
-        "aarch64-linux"
-      ]
-    then
-      chromium
-    else
-      null,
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
-  withBrowser = browser != null;
-  browserAppArmorPath =
-    if browser ? browser then "${browser.browser}/libexec/chromium/chromium" else lib.getExe browser;
-
-  runtimePackages =
-    lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ]
-    ++ lib.optionals enableAzureDevOps [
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
-  wrapperArgs =
-    lib.optionals (runtimePackages != [ ]) [
-      "--prefix"
-      "PATH"
-      ":"
-      (lib.makeBinPath runtimePackages)
-    ]
-    ++ [
-      # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
-      "--set-default"
-      "T3CODE_CLOUDFLARED_PATH"
-      (lib.getExe cloudflared)
-      # Opt out by default until upstream provides a setting.
-      # https://github.com/pingdotgg/t3code/issues/1397
-      "--set-default"
-      "T3CODE_TELEMETRY_ENABLED"
-      (lib.boolToString enableTelemetry)
-    ]
-    # Both launchers use the separately built resource monitor.
-    ++ lib.optionals enableResourceMonitor [
-      "--set-default"
-      "T3CODE_RESOURCE_MONITOR_PATH"
-      (lib.getExe t3code-resource-monitor)
-    ]
-    ++ lib.optionals withBrowser [
-      "--set-default"
-      "T3CODE_BROWSER_PATH"
-      (lib.getExe browser)
-      "--set-default"
-      "T3CODE_BROWSER_APPARMOR_PATH"
-      browserAppArmorPath
-    ];
-
-in
-symlinkJoin (finalAttrs: {
-  pname = "t3code";
-  inherit (t3code-unwrapped) version;
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  paths = [ t3code-unwrapped ];
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  postBuild = ''
-    wrapProgram "$out/bin/t3" ${lib.escapeShellArgs wrapperArgs}
-    wrapProgram "$out/bin/t3code-desktop" ${lib.escapeShellArgs wrapperArgs} \
-      --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
-  '';
-
-  passthru = {
-    unwrapped = t3code-unwrapped;
-    resourceMonitor = t3code-resource-monitor;
-  }
-  // lib.optionalAttrs withBrowser {
-    inherit browser;
-    tests.browser = callPackage ./browser-test.nix {
-      inherit browser;
-      t3code = finalAttrs.finalPackage;
-    };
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
-      sourceProvenance
-      maintainers
-      mainProgram
-      mainDarwinApp
-      platforms
-      ;
-  };
-})
diff --git a/pkgs/by-name/t3/t3code/resource-monitor.nix b/pkgs/by-name/t3/t3code/resource-monitor.nix
deleted file mode 100644
index 9260563417f2..000000000000
--- a/pkgs/by-name/t3/t3code/resource-monitor.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  darwin,
-  lib,
-  linkFarm,
-  ps,
-  rustPlatform,
-  stdenv,
-  t3code-unwrapped,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "t3code-resource-monitor";
-  inherit (t3code-unwrapped) version src;
-
-  sourceRoot = "${t3code-unwrapped.src.name}/native/resource-monitor";
-
-  cargoHash = "sha256-QartZALjE2BxgfKcV3CJjtG6oSNE/Vcbz2ESx1UrRbk=";
-
-  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    ps
-    (linkFarm "bsd-date" { "bin/date" = lib.getExe' darwin.shell_cmds "date"; })
-  ];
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
index 8c94cc941071..000000000000
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ /dev/null
@@ -1,338 +0,0 @@
-{
-  autoPatchelfHook,
-  callPackage,
-  cctools,
-  copyDesktopItems,
-  electron_44,
-  fetchFromGitHub,
-  installShellFiles,
-  jq,
-  lib,
-  libicns,
-  libsecret,
-  libxkbcommon,
-  makeBinaryWrapper,
-  makeDesktopItem,
-  nix-update-script,
-  nodejs_26,
-  pkg-config,
-  stdenv,
-  swift,
-  vulkan-loader,
-  writeDarwinBundle,
-  xcbuild,
-  fetchPnpmDeps,
-  pnpm_12,
-  pnpmConfigHook,
-  pnpmBuildHook,
-}:
-
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    appName = "T3 Code (Beta)";
-    nodeArch = stdenv.hostPlatform.node.arch;
-    nodePlatform = stdenv.hostPlatform.node.platform;
-    electron = electron_44;
-    # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
-    nodejs = nodejs_26;
-    pnpm = pnpm_12;
-    captureHelpers = lib.genAttrs [ "kde" "hyprland" ] (
-      backend:
-      callPackage ./capture-helper.nix {
-        inherit backend;
-        inherit (finalAttrs) src version;
-      }
-    );
-    desktopIcon =
-      if stdenv.hostPlatform.isDarwin then
-        "assets/prod/black-macos-1024.png"
-      else
-        "assets/prod/black-universal-1024.png";
-
-  in
-  {
-    pname = "t3code-unwrapped";
-    version = "0.1.17";
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    src = fetchFromGitHub {
-      owner = "pingdotgg";
-      repo = "t3code";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-S9Rq49GulW3bryT66IfT1wvAtw5zswnT8JvfPwgxazM=";
-    };
-
-    patches = lib.optional stdenv.hostPlatform.isLinux ./use-system-browser.patch;
-
-    postPatch = ''
-      # The public identifiers are baked into the web client at build time.
-      cp .env.example .env
-    '';
-
-    nativeBuildInputs = [
-      installShellFiles
-      jq
-      makeBinaryWrapper
-      nodejs
-      pnpmConfigHook
-      pnpmBuildHook
-      pnpm
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      autoPatchelfHook
-      copyDesktopItems
-      pkg-config
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      cctools.libtool
-      libicns
-      swift
-      writeDarwinBundle
-      xcbuild
-    ];
-
-    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-      libsecret
-      libxkbcommon
-      stdenv.cc.cc.lib
-      vulkan-loader
-    ];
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
-    # pnpm <12.20 misses the undici catalog override in frozen installs.
-    prePnpmInstall = ''
-      substituteInPlace apps/server/package.json \
-        --replace-fail '"undici": "catalog:"' '"undici": "8.12.4"'
-    '';
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit pnpm;
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        pnpmWorkspaces
-        prePnpmInstall
-        ;
-
-      fetcherVersion = 5;
-      hash = "sha256-/OnlJ15FHNm53qjSpTW5l8007olKp5cAuJ18dk6VAzI=";
-    };
-
-    # Don't let pnpm reinstall dependencies after the version update.
-    env.pnpm_config_verify_deps_before_run = "false";
-
-    preBuild = ''
-      node scripts/update-release-package-versions.ts ${finalAttrs.version}
-
-      # pnpmConfigHook only patches root node_modules. Workspace shims must also
-      # use Nix's shell: macOS /bin/sh breaks pnpm's sandbox helper lookup.
-      patchShebangs apps/*/node_modules packages/*/node_modules scripts/node_modules
-    '';
-
-    pnpmBuildScript = "build:desktop";
-
-    # Some npm packages ship musl and glibc binaries together.
-    autoPatchelfIgnoreMissingDeps = [ "libc.musl-*.so.*" ];
-
-    # Speech backends load sibling libraries relative to their own directory.
-    autoPatchelfFlags = [ "--preserve-origin" ];
-
-    # Generate the bundle while the packaging scripts still have their dependencies.
-    preInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
-      png2icns \
-        "$out/Applications/${appName}.app/Contents/Resources/t3code.icns" \
-        ${desktopIcon}
-
-      # writeDarwinBundle is a shebangless bash script; run it explicitly via
-      # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
-      ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
-        "$out" "${appName}" t3code-desktop t3code
-
-      # Import upstream's usage descriptions without running its packaging CLI.
-      pnpm --dir scripts exec node --input-type=module - \
-        "$out/Applications/${appName}.app/Contents/Info.plist" <<'EOF'
-      import { readFileSync, writeFileSync } from "node:fs";
-      import { Effect, Path } from "effect";
-      import plist from "plist";
-      import { createBuildConfig } from "./build-desktop-artifact.ts";
-
-      const config = createBuildConfig("mac", "dir", "${finalAttrs.version}", false, false);
-      const { mac } = await Effect.runPromise(Effect.provide(config, Path.layer));
-      const file = process.argv[2];
-      const info = plist.parse(readFileSync(file, "utf8"));
-      for (const [key, value] of Object.entries(mac.extendInfo)) {
-        if (/^NS.*UsageDescription$/.test(key)) info[key] = value;
-      }
-      writeFileSync(file, plist.build(info));
-      EOF
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      # Reinstall runtime dependencies because --prod leaves previously installed
-      # build tools in node_modules/.pnpm.
-      rm -rf node_modules apps/{server,desktop}/node_modules
-      pnpm install --offline --prod --ignore-scripts --frozen-lockfile \
-        --filter t3 --filter @t3tools/desktop
-
-      # Keep only the native binaries for this platform.
-      rm -rf apps/server/node_modules/node-pty/third_party/conpty
-      find node_modules -type d -path '*/prebuilds/*' \
-        ! -path '*/prebuilds/${nodePlatform}-${nodeArch}*' -prune -exec rm -r {} +
-      find apps/server/node_modules/onnxruntime-node/bin/napi-v6 -mindepth 2 -maxdepth 2 \
-        ! -path '*/${nodePlatform}/${nodeArch}' -exec rm -r {} +
-
-      mkdir -p "$out/libexec/t3code"
-      cp -r --parents \
-        node_modules apps/server/{node_modules,dist} apps/desktop/{node_modules,dist-electron} \
-        "$out/libexec/t3code"
-
-      # Electron derives the app name, and with it the safeStorage keyring /
-      # Keychain identity, from `productName` or `name`. Use `t3code` like the
-      # official builds so encrypted data stays readable across rebrands.
-      jq '.name = "t3code" | del(.productName)' apps/desktop/package.json \
-        > "$out"/libexec/t3code/apps/desktop/package.json
-
-      install -Dm444 ${desktopIcon} \
-        "$out"/libexec/t3code/apps/desktop/prod-resources/icon.png
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm755 \
-        native/browser-secret/build/${nodeArch}/t3-browser-secret \
-        "$out"/libexec/t3code/apps/desktop/prod-resources/browser-secret/t3-browser-secret
-
-      # Shared Electron uses the unpackaged resource paths in DesktopSnapShot.
-      while IFS= read -r file; do
-        install -Dm444 "apps/desktop/gnome-extension/$file" \
-          "$out/libexec/t3code/apps/desktop/gnome-extension/$file"
-      done < <(jq -r '.files[]' apps/desktop/gnome-extension/bundle.json)
-
-      # The setup code rejects symlinks, including for bundled helpers.
-      install -Dm755 ${lib.getExe captureHelpers.kde} \
-        "$out/libexec/t3code/native/kde-snap-shot/target/release/t3-kde-snap-shot"
-      install -Dm755 ${lib.getExe captureHelpers.hyprland} \
-        "$out/libexec/t3code/native/hyprland-snap-shot/target/release/t3-hyprland-snap-shot"
-      cp -r ${captureHelpers.hyprland}/share/t3code/hyprland-capture/protocols \
-        "$out/libexec/t3code/native/hyprland-snap-shot/"
-    ''
-    + ''
-
-      # Drop dangling workspace links and exclude source maps like upstream.
-      find "$out/libexec/t3code" \( -xtype l -o -name '*.map' \) -delete
-
-      makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
-        --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
-
-      makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
-        --add-flags "$out"/libexec/t3code/apps/desktop \
-        --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
-        --inherit-argv0
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Shared Electron looks for the Apple Speech helper in the source tree layout.
-      helper=native/apple-speech/build/${nodeArch}/t3-apple-speech
-      install -Dm755 "$helper" "$out/libexec/t3code/$helper"
-
-      # ONNX ships a second copy under the full version number.
-      onnx="$out/libexec/t3code/apps/server/node_modules/onnxruntime-node/bin/napi-v6/darwin/${nodeArch}"
-      if [[ -f "$onnx/libonnxruntime.1.dylib" && ! -L "$onnx/libonnxruntime.1.dylib" ]]; then
-        rm -f "$onnx"/libonnxruntime.1.*.*.dylib
-      fi
-    ''
-    + ''
-      install -Dm444 ${desktopIcon} \
-        "$out"/share/icons/hicolor/1024x1024/apps/t3code.png
-      install -Dm444 assets/prod/logo.svg \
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
-    preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      # Load Vulkan with Koffi so Read Aloud's downloaded plugin can find it.
-      patchelf --add-needed libvulkan.so.1 \
-        "$out/libexec/t3code/node_modules/.pnpm/node_modules/@koromix/koffi-linux-${nodeArch}/linux_${nodeArch}/koffi.node"
-    '';
-
-    doInstallCheck = stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-    installCheckPhase = ''
-      runHook preInstallCheck
-
-      # Electron can expose missing C++ dependencies that standalone Node masks.
-      cd "$out/libexec/t3code/apps/server"
-      ELECTRON_RUN_AS_NODE=1 ${lib.getExe electron} --input-type=module -e '
-        import "onnxruntime-node";
-        import { getAvailableBackends } from "transcribe-cpp";
-        if (!getAvailableBackends().some(backend => backend.kind === "cpu")) {
-          throw new Error("Native speech CPU backend is unavailable");
-        }
-      '
-
-      runHook postInstallCheck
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
-        startupNotify = true;
-        startupWMClass = "com.t3tools.T3Code";
-        categories = [ "Development" ];
-        mimeTypes = [ "x-scheme-handler/t3code" ];
-      })
-    ];
-
-    passthru = {
-      inherit captureHelpers;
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
-      sourceProvenance = with lib.sourceTypes; [
-        fromSource
-        binaryNativeCode # Native Node.js modules
-        binaryBytecode # WebAssembly
-      ];
-      maintainers = with lib.maintainers; [
-        _0x4bs3nt
-        iamanaws
-        qweered
-      ];
-      mainProgram = "t3code-desktop";
-      mainDarwinApp = "${appName}.app";
-      inherit (nodejs.meta) platforms;
-    };
-  }
-)
diff --git a/pkgs/by-name/t3/t3code/use-system-browser.patch b/pkgs/by-name/t3/t3code/use-system-browser.patch
deleted file mode 100644
index 0fdfcdd6ec64..000000000000
--- a/pkgs/by-name/t3/t3code/use-system-browser.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-Use the browser selected by the Nix wrapper for previews and setup.
-Keep the upstream defaults when no browser is configured.
-
---- a/apps/server/src/cli/browser.ts
-+++ b/apps/server/src/cli/browser.ts
-@@ -170,4 +170,6 @@
-           : "";
--      const browser = yield* installedBrowser(baseDirPath);
-+      const browser = env.T3CODE_BROWSER_PATH
-+        ? Option.some(env.T3CODE_BROWSER_PATH)
-+        : yield* installedBrowser(baseDirPath);
-       const missing = Option.isSome(browser)
-         ? yield* PreviewBrowserHost.missingLibraries(browser.value)
---- a/apps/server/src/preview/PreviewBrowser.ts
-+++ b/apps/server/src/preview/PreviewBrowser.ts
-@@ -184,5 +184,6 @@
-
-   const installedExecutable = (release: PreviewBrowserRelease) => {
--    const executable = path.join(installRoot, release.version, executableName);
-+    const executable =
-+      process.env.T3CODE_BROWSER_PATH || path.join(installRoot, release.version, executableName);
-     return fs.stat(executable).pipe(
-       Effect.map((info) =>
---- a/apps/server/src/preview/PreviewBrowserHost.ts
-+++ b/apps/server/src/preview/PreviewBrowserHost.ts
-@@ -17,5 +17,9 @@
- /** Set on Ubuntu 23.10+: unprivileged user namespaces need an AppArmor profile. */
- const USERNS_RESTRICTION = "/proc/sys/kernel/apparmor_restrict_unprivileged_userns";
--export const APPARMOR_PROFILE_PATH = "/etc/apparmor.d/t3-chrome-headless-shell";
-+// Give each browser in /nix/store its own profile.
-+const browserPath = process.env.T3CODE_BROWSER_APPARMOR_PATH;
-+const profileName = browserPath ? `t3-nix-${browserPath.split("/")[3]}` : "t3-chrome-headless-shell";
-+const profileTarget = browserPath ?? "/**/tools/chrome-headless-shell/*/*/chrome-headless-shell";
-+export const APPARMOR_PROFILE_PATH = `/etc/apparmor.d/${profileName}`;
-
- /** Match Ubuntu's Chrome profile; unconfined adds nothing beyond userns. */
-@@ -24,8 +28,8 @@
- include <tunables/global>
-
--profile t3-chrome-headless-shell /**/tools/chrome-headless-shell/*/*/chrome-headless-shell flags=(unconfined) {
-+profile ${profileName} ${profileTarget} flags=(unconfined) {
-   userns,
-
--  include if exists <local/t3-chrome-headless-shell>
-+  include if exists <local/${profileName}>
- }
- `;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 92a713441c00..ccccb26e3932 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2824,6 +2824,7 @@ mapAliases {
   syrics = throw "'syrics' has been removed because it has been archived upstream 2026-02-22. Upstream suggests librelyrics as a replacement, which is not yet packaged in nixpkgs."; # Added 2026-10-23
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
+  t3code = warnAlias "'t3code' has been renamed to 't3code-desktop'" t3code-desktop; # Added 2026-12-21
   t-rex = throw "'t-rex' has been removed due to being broken in nixpkgs and the maintainer upstream replacing it with `bbox`. See <https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex>"; # Added 2026-11-15
   tabnine = throw "'tabnine' has been removed as its source is unavailable"; # Added 2026-10-03
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
