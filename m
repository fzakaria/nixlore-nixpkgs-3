From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] t3code: ship only runtime dependencies
Date: Mon, 16 Nov 2026 19:10:37 +0000
Message-ID: <589125.patch.e83cc54d119a@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/e83cc54d119aa2f5ce3ed4c62ad9f3b52c109bcd
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/package.nix   |  1 +
 pkgs/by-name/t3/t3code/unwrapped.nix | 51 +++++++++++++++-------------
 2 files changed, 29 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index d15e8b77066b..44d13adc42a8 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -141,6 +141,7 @@ symlinkJoin (finalAttrs: {
       downloadPage
       changelog
       license
+      sourceProvenance
       maintainers
       mainProgram
       platforms
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 88a43894f1c3..565bcee6571f 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -11,10 +11,8 @@
   makeBinaryWrapper,
   makeDesktopItem,
   nix-update-script,
-  node-gyp,
   nodejs_26,
   pkg-config,
-  python3,
   stdenv,
   writeDarwinBundle,
   xcbuild,
@@ -22,7 +20,6 @@
   pnpm_12,
   pnpmConfigHook,
   pnpmBuildHook,
-  cacert,
 }:
 
 stdenv.mkDerivation (
@@ -30,6 +27,7 @@ stdenv.mkDerivation (
   let
     appName = "T3 Code (Beta)";
     nodeArch = stdenv.hostPlatform.node.arch;
+    nodePlatform = stdenv.hostPlatform.node.platform;
     electron = electron_44;
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
@@ -78,13 +76,10 @@ stdenv.mkDerivation (
       installShellFiles
       jq
       makeBinaryWrapper
-      node-gyp
       nodejs
-      python3
       pnpmConfigHook
       pnpmBuildHook
       pnpm
-      cacert
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       copyDesktopItems
@@ -135,11 +130,6 @@ stdenv.mkDerivation (
     preBuild = ''
       node scripts/update-release-package-versions.ts ${finalAttrs.version}
 
-      export npm_config_nodedir=${nodejs}
-      # Exclude the `@t3tools/monorepo` workspace from the pending rebuild since
-      # `vp config` needs git
-      pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'
-
       # pnpmConfigHook only patches root node_modules. Workspace shims must also
       # use Nix's shell: macOS /bin/sh breaks pnpm's sandbox helper lookup.
       patchShebangs apps/*/node_modules packages/*/node_modules scripts/node_modules
@@ -147,10 +137,6 @@ stdenv.mkDerivation (
 
     pnpmBuildScript = "build:desktop";
 
-    postBuild = ''
-      pnpm vp cache clean
-    '';
-
     # Many dependencies vendors many prebuilt native artifacts for non-host
     # platforms, and some of those binaries are statically linked. Let fixup
     # handle wrappers, shebangs, and stripping, but skip patchelf on the
@@ -164,8 +150,21 @@ stdenv.mkDerivation (
     installPhase = ''
       runHook preInstall
 
+      # Reinstall runtime dependencies because --prod leaves previously installed
+      # build tools in node_modules/.pnpm.
+      rm -rf node_modules apps/{server,desktop}/node_modules
+      pnpm install --offline --prod --ignore-scripts --frozen-lockfile \
+        --filter t3 --filter @t3tools/desktop
+
+      # Keep only the native binaries for this platform.
+      rm -rf apps/server/node_modules/node-pty/third_party/conpty
+      find node_modules -type d -path '*/prebuilds/*' \
+        ! -path '*/prebuilds/${nodePlatform}-${nodeArch}*' -prune -exec rm -r {} +
+      find apps/server/node_modules/onnxruntime-node/bin/napi-v6 -mindepth 2 -maxdepth 2 \
+        ! -path '*/${nodePlatform}/${nodeArch}' -exec rm -r {} +
+
       mkdir -p "$out/libexec/t3code"
-      cp -r --parents --no-preserve=mode \
+      cp -r --parents \
         node_modules apps/server/{node_modules,dist} apps/desktop/{node_modules,dist-electron} \
         "$out/libexec/t3code"
 
@@ -185,7 +184,8 @@ stdenv.mkDerivation (
     ''
     + ''
 
-      find "$out"/libexec/t3code -xtype l -delete
+      # Drop dangling workspace links and exclude source maps like upstream.
+      find "$out/libexec/t3code" \( -xtype l -o -name '*.map' \) -delete
 
       makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
         --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
@@ -195,12 +195,6 @@ stdenv.mkDerivation (
         --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # node-pty tries to chmod this helper at runtime, but the Nix store is
-      # immutable by then.
-      find "$out"/libexec/t3code \
-        -path '*/node-pty/prebuilds/darwin-*/spawn-helper' \
-        -exec chmod 755 {} +
-
       mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
       png2icns \
         "$out/Applications/${appName}.app/Contents/Resources/t3code.icns" \
@@ -210,6 +204,12 @@ stdenv.mkDerivation (
       # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
       ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
         "$out" "${appName}" t3code-desktop t3code
+
+      # ONNX ships a second copy under the full version number.
+      onnx="$out/libexec/t3code/apps/server/node_modules/onnxruntime-node/bin/napi-v6/darwin/${nodeArch}"
+      if [[ -f "$onnx/libonnxruntime.1.dylib" && ! -L "$onnx/libonnxruntime.1.dylib" ]]; then
+        rm -f "$onnx"/libonnxruntime.1.*.*.dylib
+      fi
     ''
     + ''
       install -Dm444 ${desktopIcon} \
@@ -259,6 +259,11 @@ stdenv.mkDerivation (
       downloadPage = "https://t3.codes/download";
       changelog = "https://github.com/pingdotgg/t3code/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.mit;
+      sourceProvenance = with lib.sourceTypes; [
+        fromSource
+        binaryNativeCode # Native Node.js modules
+        binaryBytecode # WebAssembly
+      ];
       maintainers = with lib.maintainers; [
         _0x4bs3nt
         iamanaws
