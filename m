From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] t3code: 0.1.8 -> 0.1.17
Date: Mon, 16 Nov 2026 19:10:36 +0000
Message-ID: <589125.patch.d5f1aa0f27b4@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/d5f1aa0f27b4e295e118267b2b254bb60af5702c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.2-Sol)
Assisted-by: Codex (GPT-6.2-Astra)
Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/resource-monitor.nix | 12 +++-
 pkgs/by-name/t3/t3code/unwrapped.nix        | 63 ++++++++++-----------
 2 files changed, 40 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/resource-monitor.nix b/pkgs/by-name/t3/t3code/resource-monitor.nix
index 021f6c2fb97a..9260563417f2 100644
--- a/pkgs/by-name/t3/t3code/resource-monitor.nix
+++ b/pkgs/by-name/t3/t3code/resource-monitor.nix
@@ -1,5 +1,10 @@
 {
+  darwin,
+  lib,
+  linkFarm,
+  ps,
   rustPlatform,
+  stdenv,
   t3code-unwrapped,
 }:
 
@@ -9,7 +14,12 @@ rustPlatform.buildRustPackage {
 
   sourceRoot = "${t3code-unwrapped.src.name}/native/resource-monitor";
 
-  cargoHash = "sha256-5cmG2daM1bVOA23gjjoalbx0fEL1hmqV6WZov0sUZp8=";
+  cargoHash = "sha256-QartZALjE2BxgfKcV3CJjtG6oSNE/Vcbz2ESx1UrRbk=";
+
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    ps
+    (linkFarm "bsd-date" { "bin/date" = lib.getExe' darwin.shell_cmds "date"; })
+  ];
 
   meta = {
     description = "Native resource diagnostics sidecar for T3 Code";
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index f330a26d2b52..88a43894f1c3 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -15,7 +15,6 @@
   nodejs_26,
   pkg-config,
   python3,
-  spdx-license-list-data,
   stdenv,
   writeDarwinBundle,
   xcbuild,
@@ -30,6 +29,7 @@ stdenv.mkDerivation (
   finalAttrs:
   let
     appName = "T3 Code (Beta)";
+    nodeArch = stdenv.hostPlatform.node.arch;
     electron = electron_44;
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
@@ -43,7 +43,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "t3code-unwrapped";
-    version = "0.1.8";
+    version = "0.1.17";
     strictDeps = true;
     __structuredAttrs = true;
 
@@ -51,19 +51,10 @@ stdenv.mkDerivation (
       owner = "pingdotgg";
       repo = "t3code";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-QPZpT/1zm5sLIDw3AOzUCIrmOFPwUU8jP/q1A8GzLow=";
+      hash = "sha256-S9Rq49GulW3bryT66IfT1wvAtw5zswnT8JvfPwgxazM=";
     };
 
-    postPatch = ''
-      substituteInPlace apps/web/vite.config.ts \
-        --replace-fail 'const host = explicitHost || "localhost";' \
-                       'const host = explicitHost || "127.0.0.1";'
-
-      mkdir -p .generated/third-party-licenses/spdx/v3.28.0
-      cp ${spdx-license-list-data.json}/json/details/*.json \
-        .generated/third-party-licenses/spdx/v3.28.0
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
+    postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
       substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
         --replace-fail 'const executable = path.join(installRoot, release.version, executableName);' \
                        'const executable = process.env.T3CODE_BROWSER_PATH || path.join(installRoot, release.version, executableName);'
@@ -118,6 +109,12 @@ stdenv.mkDerivation (
       "@t3tools/scripts..."
     ];
 
+    # pnpm <12.20 misses the undici catalog override in frozen installs.
+    prePnpmInstall = ''
+      substituteInPlace apps/server/package.json \
+        --replace-fail '"undici": "catalog:"' '"undici": "8.12.4"'
+    '';
+
     pnpmDeps = fetchPnpmDeps {
       inherit pnpm;
       inherit (finalAttrs)
@@ -125,24 +122,27 @@ stdenv.mkDerivation (
         version
         src
         pnpmWorkspaces
+        prePnpmInstall
         ;
 
       fetcherVersion = 5;
-      hash = "sha256-ir2iMNpT5nA4ieTZT/7v5tawKH137DcfGFuzgxHfJjY=";
+      hash = "sha256-/OnlJ15FHNm53qjSpTW5l8007olKp5cAuJ18dk6VAzI=";
     };
 
-    preBuild = ''
-      # pnpm otherwise detects the package version updates below as
-      # dependency drift and runs another install, including lifecycle scripts.
-      export pnpm_config_verify_deps_before_run=false
+    # Don't let pnpm reinstall dependencies after the version update.
+    env.pnpm_config_verify_deps_before_run = "false";
 
+    preBuild = ''
       node scripts/update-release-package-versions.ts ${finalAttrs.version}
 
       export npm_config_nodedir=${nodejs}
-      export ELECTRON_SKIP_BINARY_DOWNLOAD=1
       # Exclude the `@t3tools/monorepo` workspace from the pending rebuild since
       # `vp config` needs git
       pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'
+
+      # pnpmConfigHook only patches root node_modules. Workspace shims must also
+      # use Nix's shell: macOS /bin/sh breaks pnpm's sandbox helper lookup.
+      patchShebangs apps/*/node_modules packages/*/node_modules scripts/node_modules
     '';
 
     pnpmBuildScript = "build:desktop";
@@ -164,12 +164,10 @@ stdenv.mkDerivation (
     installPhase = ''
       runHook preInstall
 
-      mkdir --parents "$out"/libexec/t3code/apps/desktop "$out"/libexec/t3code/apps/server
-      cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code
-      cp --recursive --no-preserve=mode apps/server/{node_modules,dist} "$out"/libexec/t3code/apps/server
-      cp --recursive --no-preserve=mode \
-        apps/desktop/{node_modules,dist-electron} \
-        "$out"/libexec/t3code/apps/desktop
+      mkdir -p "$out/libexec/t3code"
+      cp -r --parents --no-preserve=mode \
+        node_modules apps/server/{node_modules,dist} apps/desktop/{node_modules,dist-electron} \
+        "$out/libexec/t3code"
 
       # Electron derives the app name, and with it the safeStorage keyring /
       # Keychain identity, from `productName` or `name`. Use `t3code` like the
@@ -177,13 +175,12 @@ stdenv.mkDerivation (
       jq '.name = "t3code" | del(.productName)' apps/desktop/package.json \
         > "$out"/libexec/t3code/apps/desktop/package.json
 
-      mkdir --parents "$out"/libexec/t3code/apps/desktop/prod-resources
-      install --mode=444 ${desktopIcon} \
+      install -Dm444 ${desktopIcon} \
         "$out"/libexec/t3code/apps/desktop/prod-resources/icon.png
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       install -Dm755 \
-        native/browser-secret/build/${stdenv.hostPlatform.node.arch}/t3-browser-secret \
+        native/browser-secret/build/${nodeArch}/t3-browser-secret \
         "$out"/libexec/t3code/apps/desktop/prod-resources/browser-secret/t3-browser-secret
     ''
     + ''
@@ -215,11 +212,9 @@ stdenv.mkDerivation (
         "$out" "${appName}" t3code-desktop t3code
     ''
     + ''
-      mkdir --parents \
-        "$out"/share/icons/hicolor/{1024x1024,scalable}/apps
-      install --mode=444 ${desktopIcon} \
+      install -Dm444 ${desktopIcon} \
         "$out"/share/icons/hicolor/1024x1024/apps/t3code.png
-      install --mode=444 assets/prod/logo.svg \
+      install -Dm444 assets/prod/logo.svg \
         "$out"/share/icons/hicolor/scalable/apps/t3code.svg
 
       runHook postInstall
@@ -233,7 +228,7 @@ stdenv.mkDerivation (
 
     postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
       # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
-      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${stdenv.hostPlatform.node.arch}/pty.node; do
+      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${nodeArch}/pty.node; do
         patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
       done
     '';
@@ -246,7 +241,7 @@ stdenv.mkDerivation (
         exec = "t3code-desktop %U";
         terminal = false;
         icon = "t3code";
-        startupWMClass = "t3code";
+        startupWMClass = "com.t3tools.T3Code";
         categories = [ "Development" ];
       })
     ];
