From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] t3code: ship only runtime dependencies
Date: Mon, 21 Dec 2026 13:19:30 +0000
Message-ID: <605531.patch.273cfa18fe38@nixpkgs.nixlore.dev>
In-Reply-To: <605531@nixpkgs.nixlore.dev>
References: <605531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605531/commits/273cfa18fe3880b28fd885649c9042da1cdec512
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 36 ++++++++++------------------
 1 file changed, 13 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index e0292a39a572..aafb327ae458 100644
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
@@ -58,13 +55,10 @@ stdenv.mkDerivation (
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
@@ -116,11 +110,6 @@ stdenv.mkDerivation (
 
       node scripts/update-release-package-versions.ts ${finalAttrs.version}
 
-      export npm_config_nodedir=${nodejs}
-      # Exclude the `@t3tools/monorepo` workspace from the pending rebuild since
-      # `vp config` needs git
-      pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'
-
       # pnpmConfigHook only patches root node_modules. Workspace shims must also
       # use Nix's shell: macOS /bin/sh breaks pnpm's sandbox helper lookup.
       patchShebangs apps/*/node_modules packages/*/node_modules scripts/node_modules
@@ -128,10 +117,6 @@ stdenv.mkDerivation (
 
     pnpmBuildScript = "build:desktop";
 
-    postBuild = ''
-      pnpm vp cache clean
-    '';
-
     # Many dependencies vendors many prebuilt native artifacts for non-host
     # platforms, and some of those binaries are statically linked. Let fixup
     # handle wrappers, shebangs, and stripping, but skip patchelf on the
@@ -145,8 +130,18 @@ stdenv.mkDerivation (
     installPhase = ''
       runHook preInstall
 
+      # Reinstall runtime dependencies because --prod leaves previously installed
+      # build tools in node_modules/.pnpm.
+      rm -rf node_modules apps/{server,desktop}/node_modules
+      pnpm install --offline --prod --ignore-scripts --frozen-lockfile \
+        --filter t3 --filter @t3tools/desktop
+
+      # Match upstream's pruneOnnxBindings for the dictation cleanup worker.
+      find apps/server/node_modules/onnxruntime-node/bin/napi-v6 -mindepth 2 -maxdepth 2 \
+        ! -path '*/${stdenv.hostPlatform.node.platform}/${nodeArch}' -exec rm -r {} +
+
       mkdir -p "$out/libexec/t3code"
-      cp -r --parents --no-preserve=mode \
+      cp -r --parents \
         node_modules apps/server/{node_modules,dist} apps/desktop/{node_modules,dist-electron} \
         "$out/libexec/t3code"
 
@@ -166,7 +161,8 @@ stdenv.mkDerivation (
     ''
     + ''
 
-      find "$out"/libexec/t3code -xtype l -delete
+      # Drop dangling workspace links and exclude source maps like upstream.
+      find "$out/libexec/t3code" \( -xtype l -o -name '*.map' \) -delete
 
       makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
         --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
@@ -176,12 +172,6 @@ stdenv.mkDerivation (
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
