From: "Chris Portela" <chris@chrisportela.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: 2026.10.5 -> 2026.12.17
Date: Wed, 23 Dec 2026 17:26:07 +0000
Message-ID: <606548.patch.58793d8584b1@nixpkgs.nixlore.dev>
In-Reply-To: <606548@nixpkgs.nixlore.dev>
References: <606548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606548/commits/58793d8584b182458ecc470f7ddda5593ae577d0
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openclaw/openclaw/releases/tag/v2026.12.17

The new worker-deploy build step embeds the darwin @openclaw/fs-safe
native addons and downloads them from the npm registry unless they are
already in .artifacts/worker-native-assets. Fetch the pinned archives
with fetchurl and pre-seed that cache so the build stays offline;
upstream verifies each archive against its lockfile integrity.

nix-update does not touch those pins, so the update script now reads
them from the new release's pnpm-lock.yaml (as pinned by the root
@openclaw/fs-safe) and rewrites them, failing loudly if they cannot be
resolved.

Also drop the dangling pnpm workspace links to the new private
@openclaw/solid-lint and openclaw-inline-incident-example packages,
which are not installed and trip noBrokenSymlinks.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/op/openclaw/package.nix | 40 +++++++++++++++++++++++++---
 pkgs/by-name/op/openclaw/update.sh   | 38 ++++++++++++++++++++++++--
 2 files changed, 73 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 874d79d79cb0..7a6e435b9e62 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   buildPackages,
   fetchFromGitHub,
+  fetchurl,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm_11,
@@ -11,10 +12,38 @@
   versionCheckHook,
   rolldown,
   installShellFiles,
-  version ? "2026.10.5",
+  version ? "2026.12.17",
 }:
 let
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
+
+  # The worker-deploy build step embeds the darwin fs-safe native addons and
+  # downloads them from the npm registry unless they are already in
+  # .artifacts/worker-native-assets. Pre-seed that cache so the build stays
+  # offline. Version and integrity must match the `@openclaw/fs-safe-darwin-*`
+  # entries pinned by the root `@openclaw/fs-safe` in pnpm-lock.yaml.
+  fsSafeNativeVersion = "0.28.2";
+  fsSafeNativeArchives = {
+    "darwin-arm64" =
+      "sha512-cixGTQu9nZkX1AdnII4MZzoywINyH7/BG9Pix0AJoE22U7lak3VVEeGKrJ7G9/8Os3SYSvtzk6eipVqNcX087Q==";
+    "darwin-x64" =
+      "sha512-+eGmrPB0xysts7HrPDi62Fu6gi69uNLNhJLYOXl/iJQxE2U9ubZWixSaY5bjlXjVSTGQii3qUU7+iDaKPIARVw==";
+  };
+  seedFsSafeNativeArchives = lib.concatStrings (
+    lib.mapAttrsToList (
+      target: integrity:
+      let
+        archive = fetchurl {
+          url = "https://registry.npmjs.org/@openclaw/fs-safe-${target}/-/fs-safe-${target}-${fsSafeNativeVersion}.tgz";
+          hash = integrity;
+        };
+      in
+      ''
+        digest=$(printf '%s' ${lib.escapeShellArg integrity} | sha256sum | cut -d' ' -f1)
+        cp ${archive} .artifacts/worker-native-assets/${target}-${fsSafeNativeVersion}-$digest.tgz
+      ''
+    ) fsSafeNativeArchives
+  );
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openclaw";
@@ -24,10 +53,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Bqk2u4hDiyqK1upJ96tc6Zu5dDNjIl/yhKtMB1XUZw=";
+    hash = "sha256-HEMhlf81qf1kRdKLrQV4xfETHe/QYNwO+yrNv7bXzbc=";
   };
 
-  pnpmDepsHash = "sha256-wOuGt0xrVC5MUJ2xn4erfkkl20TsMqIsjuLAMOSMAes=";
+  pnpmDepsHash = "sha256-wOsBXvH7iIDm6/ONdRCu66GL8sUdRPfm5W/nIsgTq8Y=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
@@ -68,6 +97,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     chmod -R u+w node_modules/rolldown node_modules/@rolldown/pluginutils \
       node_modules/.pnpm/node_modules/rolldown node_modules/.pnpm/node_modules/@rolldown/pluginutils
 
+    mkdir -p .artifacts/worker-native-assets
+    ${seedFsSafeNativeArchives}
+
     pnpm build
     pnpm ui:build
 
@@ -88,6 +120,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     rm -f $libdir/node_modules/.pnpm/node_modules/clawdbot \
       $libdir/node_modules/.pnpm/node_modules/moltbot \
+      $libdir/node_modules/.pnpm/node_modules/@openclaw/solid-lint \
+      $libdir/node_modules/.pnpm/node_modules/openclaw-inline-incident-example \
       $libdir/node_modules/.pnpm/node_modules/openclaw-control-ui \
       $libdir/node_modules/.pnpm/node_modules/@openclaw/example-ai-chat
 
diff --git a/pkgs/by-name/op/openclaw/update.sh b/pkgs/by-name/op/openclaw/update.sh
index 8075ad23540a..3c75c6c1041f 100755
--- a/pkgs/by-name/op/openclaw/update.sh
+++ b/pkgs/by-name/op/openclaw/update.sh
@@ -1,8 +1,42 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p nix-update
+#!nix-shell -I nixpkgs=./. -i bash -p nix-update yq-go
 #shellcheck shell=bash
 
 set -euo pipefail
 
 export NIXPKGS_ALLOW_INSECURE=1 # package has knownVulnerabilities
-nix-update "$UPDATE_NIX_ATTR_PATH"
+attr="$UPDATE_NIX_ATTR_PATH"
+
+nix-update "$attr"
+
+# The worker-deploy build step embeds the darwin fs-safe native addons; package.nix
+# pre-seeds them so the build stays offline. Sync their pins with the new lockfile.
+src=$(nix-build --no-out-link -A "$attr.src")
+lock="$src/pnpm-lock.yaml"
+pkgFile=$(nix-instantiate --eval --raw -A "$attr.meta.position" | sed 's/:[0-9]*$//')
+
+# pnpm-lock.yaml holds an environment document followed by the dependency document.
+deps='select(document_index == 1)'
+
+fsSafe=$(yq -r "$deps | .importers[\".\"].dependencies[\"@openclaw/fs-safe\"].version" "$lock")
+fsSafe=${fsSafe%%(*}
+
+nativeVersion=
+for target in darwin-arm64 darwin-x64; do
+  name="@openclaw/fs-safe-$target"
+  version=$(yq -r "$deps | .snapshots[\"@openclaw/fs-safe@$fsSafe\"].optionalDependencies[\"$name\"]" "$lock")
+  integrity=$(yq -r "$deps | .packages[\"$name@$version\"].resolution.integrity" "$lock")
+  if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ || $integrity != sha512-* ]]; then
+    echo "could not resolve $name for @openclaw/fs-safe@$fsSafe (got '$version' '$integrity')" >&2
+    exit 1
+  fi
+  if [[ -n $nativeVersion && $nativeVersion != "$version" ]]; then
+    echo "darwin fs-safe addons disagree on version ($nativeVersion vs $version)" >&2
+    exit 1
+  fi
+  nativeVersion=$version
+  # -z: nixfmt may wrap the long hash onto the line after `=`.
+  sed -z -i "s|\"$target\" =\([[:space:]]*\)\"sha512-[^\"]*\";|\"$target\" =\1\"$integrity\";|" "$pkgFile"
+done
+
+sed -i "s|fsSafeNativeVersion = \"[^\"]*\";|fsSafeNativeVersion = \"$nativeVersion\";|" "$pkgFile"
