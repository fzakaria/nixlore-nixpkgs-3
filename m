From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: 2.39.0 -> 3.0.0
Date: Mon, 21 Dec 2026 18:41:34 +0000
Message-ID: <605645.patch.b1eabb54bd10@nixpkgs.nixlore.dev>
In-Reply-To: <605645@nixpkgs.nixlore.dev>
References: <605645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605645/commits/b1eabb54bd100dfc5f3bf47055d40228191b0b25
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 70346ed513ac1bdf9ae774d5e4cb1c6deba52c29)
---
 doc/release-notes/rl-2611.section.md       |  2 +
 pkgs/by-name/au/audiobookshelf/client.nix  | 52 ++++++++++++++++------
 pkgs/by-name/au/audiobookshelf/package.nix | 20 +++++----
 pkgs/by-name/au/audiobookshelf/update.sh   |  9 ++++
 4 files changed, 61 insertions(+), 22 deletions(-)
 create mode 100755 pkgs/by-name/au/audiobookshelf/update.sh

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 172459283779..e99fd01dbfa8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -48,6 +48,8 @@
 
 - `pmd` has been updated from 6 to 7. Its command-line interface now uses subcommands: use `pmd check`, `pmd cpd`, `pmd cpd-gui`, `pmd designer`, and `pmd ast-dump` in place of the former standalone commands. The `bgastviewer` and `designerold` tools have been removed. See the [PMD 7 migration guide](https://docs.pmd-code.org/latest/pmd_userdocs_migrating_to_pmd7.html) for other breaking changes.
 
+- `audiobookshelf` has been updated to 3.0.0 which removes Legacy Auth Tokens, see [#4460](https://github.com/advplyr/audiobookshelf/discussions/4460) for details.
+
 - `arsenik` has been renamed to `kanata-config-aekeynox` and updated to 0.4.0, following the upstream repository.
   The configuration files moved from `share/arsenik/` to `share/kanata-config-aekeynox/` and follow the upstream file layout;
   kanata configurations that include them directly must be updated. See upstream's [`kanata.kbd`](https://github.com/OneDeadKey/kanata-config-aekeynox/blob/main/kanata.kbd).
diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index 30d8d6e39dc5..becd1bc16228 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -1,28 +1,52 @@
 {
-  src,
-  version,
+  fetchFromGitHub,
   routerBasePath,
-
-  buildNpmPackage,
   nodejs,
+
+  stdenv,
+  fetchPnpmDeps,
+  pnpm,
+  pnpmConfigHook,
+  pnpmBuildHook,
 }:
-buildNpmPackage {
+stdenv.mkDerivation (finalAttrs: {
   pname = "audiobookshelf-client";
-  inherit src version nodejs;
-
-  sourceRoot = "${src.name}/client";
+  version = "1.0.1";
 
-  npmDepsHash = "sha256-JcONKjgoReajl4KqrnjzTj5WMYdu4s6dGka274Kq51o=";
+  src = fetchFromGitHub {
+    owner = "audiobookshelf";
+    repo = "audiobookshelf-client-react";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AgS5IWV6s8KQGlZI/a+k9a+GHz8QaZ4YacbG/DaWBEs=";
+  };
 
-  env.ROUTER_BASE_PATH = routerBasePath;
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpmBuildHook
+    pnpm
+  ];
 
-  npmRebuildFlags = [ "--ignore-scripts" ];
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-Wj4ExP3aisdaZo0JKeLhGFa4HknfFAxRaQsneTJjp3o=";
+  };
 
-  npmBuildScript = "generate";
+  env = {
+    NEXT_TELEMETRY_DISABLED = "1";
+    ROUTER_BASE_PATH = routerBasePath;
+  };
 
   installPhase = ''
     runHook preInstall
-    cp -r dist "$out"
+    pnpm assemble-runtime
+    mv dist/client-react "$out"
+    # Apply the base path before the client enters the read-only store.
+    cd "$out"
+    node -e 'require("./next.config.mjs").default(require("next/constants").PHASE_PRODUCTION_SERVER)'
+    rm -r .next/abs-base-path-snapshot
     runHook postInstall
   '';
-}
+})
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index a8ed4c307d26..4bbc73e0dc9e 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -12,22 +12,21 @@
   typescript_5,
   jq,
   nixosTests,
-  nix-update-script,
   routerBasePath ? "/audiobookshelf",
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "audiobookshelf";
-  version = "2.39.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "advplyr";
     repo = "audiobookshelf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PWKUSexL/SkPNxjXOaGNC2cYFQtKuCfG2ArwczHqim4=";
+    hash = "sha256-bRQns+79WG+PelWxA3wsxaBkzHfUoLa04WtnzGFH3RI=";
   };
 
-  npmDepsHash = "sha256-llnLOD3FUIduE27J0pND3jIimwNI0oHfxOK06EaWYCc=";
+  npmDepsHash = "sha256-QcZjB38/Ok4SnCn6zU0IPmdtfkNeJAt0sMFwX7p27rQ=";
 
   nodejs = nodejs_24;
 
@@ -58,6 +57,9 @@ buildNpmPackage (finalAttrs: {
     "FFPROBE_PATH"
     (lib.getExe' ffmpeg_9-headless "ffprobe")
     "--set"
+    "NEXT_TELEMETRY_DISABLED"
+    "1"
+    "--set"
     "NODE_ENV"
     "production"
     "--set"
@@ -72,6 +74,9 @@ buildNpmPackage (finalAttrs: {
     "--set"
     "SOURCE"
     "nixpkgs"
+    "--set"
+    "REACT_CLIENT_PATH"
+    "${finalAttrs.passthru.client}"
   ];
 
   preInstall = ''
@@ -93,10 +98,9 @@ buildNpmPackage (finalAttrs: {
 
     packageOut="$out/lib/node_modules/$(jq --raw-output '.name' package.json)"
 
-    mkdir -p "$packageOut"/{client,dist-server}
+    mkdir -p "$packageOut"/dist-server
     cp -r dist-server/{index.js,package.json,server} "$packageOut"/dist-server/
     cp -r node_modules package.json "$packageOut"/
-    cp -r ${finalAttrs.passthru.client} "$packageOut"/client/dist
 
     nodejsInstallExecutables
 
@@ -107,11 +111,11 @@ buildNpmPackage (finalAttrs: {
 
   passthru = {
     client = callPackage ./client.nix {
-      inherit (finalAttrs) src version nodejs;
+      inherit (finalAttrs) nodejs;
       inherit routerBasePath;
     };
     tests.basic = nixosTests.audiobookshelf;
-    updateScript = nix-update-script { extraArgs = [ "--subpackage=client" ]; };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/au/audiobookshelf/update.sh b/pkgs/by-name/au/audiobookshelf/update.sh
new file mode 100755
index 000000000000..573b8cde59f2
--- /dev/null
+++ b/pkgs/by-name/au/audiobookshelf/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p nix-update nix jq
+
+set -euo pipefail
+
+nix-update audiobookshelf "$@"
+src=$(nix-build --no-out-link -A audiobookshelf.src)
+clientVersion=$(jq -er '.clientReactRelease | capture("^v(?<version>[0-9].*)$").version' "$src/package.json")
+nix-update audiobookshelf.client --version="$clientVersion"
