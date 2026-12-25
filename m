From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] n8n: use pnpm deploy for the production closure
Date: Fri, 25 Dec 2026 14:00:13 +0000
Message-ID: <607226.patch.a46bf3451429@nixpkgs.nixlore.dev>
In-Reply-To: <607226@nixpkgs.nixlore.dev>
References: <607226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607226/commits/a46bf3451429cb188024922303fc815b76d86f8d
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/n8/n8n/package.nix | 68 ++++++++++++++++-----------------
 1 file changed, 32 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index af79676f9d31..5b8da862c9d4 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -12,12 +12,10 @@
   node-gyp,
   cctools,
   xcbuild,
-  libkrb5,
-  libmongocrypt,
-  libpq,
   sqlite,
   dart-sass,
   makeWrapper,
+  jq,
 }:
 let
   nodejs = nodejs_26;
@@ -47,10 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0flYncbBhhSotn/EBM28Ys0TAIbAImN1rGYfTsyR5Xw=";
   };
 
-  # 3.x stopped hoisting; without it, peer deps of workspace packages (e.g. zod for
-  # packages/workflow) don't resolve outside upstream's `pnpm deploy` closure
-  pnpmInstallFlags = [ "--shamefully-hoist" ];
-
   nativeBuildInputs = [
     pnpmConfigHook
     pnpm
@@ -58,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     node-gyp # required to build sqlite3 bindings
     makeWrapper
     dart-sass
+    jq
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
@@ -66,9 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     nodejs
-    libkrb5
-    libmongocrypt
-    libpq
     sqlite
   ];
 
@@ -79,49 +71,53 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace packages/frontend/editor-ui/node_modules/sass-embedded/dist/lib/src/compiler-path.js \
       --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
 
-    pushd packages/cli/node_modules/sqlite3
-    npm_config_sqlite=${lib.getDev sqlite} node-gyp rebuild
-    popd
-
-    # TODO: use deploy after resolved https://github.com/pnpm/pnpm/issues/5315
     pnpm build --filter=n8n
 
     runHook postBuild
   '';
 
-  preInstall = ''
-    echo "Removing non-deterministic and unnecessary files"
-
-    find -type d -name .turbo -exec rm -rf {} +
-    rm node_modules/.modules.yaml
-    rm packages/nodes-base/dist/types/nodes.json
-
-    CI=true pnpm --offline --config.minimum-release-age=0 --shamefully-hoist --ignore-scripts prune --prod -w
-    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
-    rm -rf node_modules/.pnpm/{typescript*,prettier*}
-    shopt -s globstar
-    # https://github.com/pnpm/pnpm/issues/3645
-    find node_modules packages/**/node_modules -xtype l -delete
-
-    echo "Removed non-deterministic and unnecessary files"
-  '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,lib/n8n}
-    cp -r {packages,node_modules} $out/lib/n8n
+    # mirrors upstream scripts/build-n8n.mjs
+    # --no-optional avoids ERR_PNPM_DEPLOY_AMBIGUOUS_PEER
+    pnpm --filter=n8n \
+      --offline \
+      --ignore-scripts \
+      --prod \
+      --config.inject-workspace-packages=true \
+      deploy --no-optional $out/lib/n8n
+
+    # dropped by --no-optional, needed by the Edit Image node
+    mkdir -p $out/lib/n8n/node_modules/@napi-rs
+    cp -r node_modules/.pnpm/@napi-rs+{canvas,image}-*/node_modules/@napi-rs/* $out/lib/n8n/node_modules/@napi-rs/
+
+    pushd $out/lib/n8n
+    rm -f pnpm-workspace.yaml pnpm-lock.yaml node_modules/.pnpm-workspace-state-v1.json node_modules/.modules.yaml
+
+    # first-party *.map and node-definitions/**/*.ts are read at runtime
+    find node_modules/.pnpm -name "*.map" -not -path "*@file+*packages+*" -delete
+    find -type f \( -name "*.d.ts" -o -name "*.d.ts.map" -o -name "*.d.[mc]ts" \) -delete
+    # deterministic key order
+    jq -S . package.json > package.json.sorted
+    mv package.json.sorted package.json
+
+    pushd node_modules/.pnpm/sqlite3@*/node_modules/sqlite3
+    npm_config_sqlite=${lib.getDev sqlite} node-gyp rebuild
+    popd
+    popd
 
+    mkdir -p $out/bin
     # node must be on PATH: in internal runner mode the CLI spawns the
     # JS task runner via `spawn('node', ...)`, and since 2.33 a failed
     # spawn crashes n8n instead of being silently ignored
-    makeWrapper $out/lib/n8n/packages/cli/bin/n8n $out/bin/n8n \
+    makeWrapper $out/lib/n8n/bin/n8n $out/bin/n8n \
       --set N8N_RELEASE_TYPE "stable" \
       --prefix PATH : ${lib.makeBinPath [ nodejs ]}
 
     # JavaScript runner
     makeWrapper ${nodejs}/bin/node $out/bin/n8n-task-runner \
-      --add-flags "$out/lib/n8n/packages/@n8n/task-runner/dist/start.js"
+      --add-flags "$out/lib/n8n/node_modules/@n8n/task-runner/dist/start.js"
 
     # Python runner
     mkdir -p $out/lib/n8n-task-runner-python
