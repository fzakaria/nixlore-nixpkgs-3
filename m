From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] t3code: 0.1.8 -> 0.1.16
Date: Mon, 21 Dec 2026 13:19:29 +0000
Message-ID: <605531.patch.79eb3b3d9bf4@nixpkgs.nixlore.dev>
In-Reply-To: <605531@nixpkgs.nixlore.dev>
References: <605531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605531/commits/79eb3b3d9bf426cd2f82b7c917ac45f3fa47e336
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.2-Sol)
Assisted-by: Codex (GPT-6.2-Astra)
Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/resource-monitor.nix | 12 ++++-
 pkgs/by-name/t3/t3code/unwrapped.nix        | 55 ++++++++++-----------
 2 files changed, 36 insertions(+), 31 deletions(-)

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
index 2c083c7fbc8f..e0292a39a572 100644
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
+    version = "0.1.16";
     strictDeps = true;
     __structuredAttrs = true;
 
@@ -51,19 +51,9 @@ stdenv.mkDerivation (
       owner = "pingdotgg";
       repo = "t3code";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-QPZpT/1zm5sLIDw3AOzUCIrmOFPwUU8jP/q1A8GzLow=";
+      hash = "sha256-g7iwYrCBnxcIZ/oOC7JmHyY3Z32dVq6R5j0+1MJtw8M=";
     };
 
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
     nativeBuildInputs = [
       installShellFiles
       jq
@@ -99,6 +89,12 @@ stdenv.mkDerivation (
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
@@ -106,10 +102,11 @@ stdenv.mkDerivation (
         version
         src
         pnpmWorkspaces
+        prePnpmInstall
         ;
 
       fetcherVersion = 5;
-      hash = "sha256-ir2iMNpT5nA4ieTZT/7v5tawKH137DcfGFuzgxHfJjY=";
+      hash = "sha256-BOXiyB77KQ1Yp7/v5T50ptvXt66pxukpJD49RAS7X/k=";
     };
 
     preBuild = ''
@@ -120,10 +117,13 @@ stdenv.mkDerivation (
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
@@ -145,12 +145,10 @@ stdenv.mkDerivation (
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
@@ -158,13 +156,12 @@ stdenv.mkDerivation (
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
@@ -196,11 +193,9 @@ stdenv.mkDerivation (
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
@@ -214,7 +209,7 @@ stdenv.mkDerivation (
 
     postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
       # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
-      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${stdenv.hostPlatform.node.arch}/pty.node; do
+      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${nodeArch}/pty.node; do
         patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
       done
     '';
@@ -227,7 +222,7 @@ stdenv.mkDerivation (
         exec = "t3code-desktop %U";
         terminal = false;
         icon = "t3code";
-        startupWMClass = "t3code";
+        startupWMClass = "com.t3tools.T3Code";
         categories = [ "Development" ];
       })
     ];
