From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: 2.39.0 -> 3.0.0
Date: Sun, 20 Dec 2026 22:34:02 +0000
Message-ID: <605242.patch.83edc793843d@nixpkgs.nixlore.dev>
In-Reply-To: <605242@nixpkgs.nixlore.dev>
References: <605242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605242/commits/83edc793843d23eede28e8cb3aa46e9545f61cde
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md       |  2 +
 pkgs/by-name/au/audiobookshelf/client.nix  | 49 +++++++++++++++-------
 pkgs/by-name/au/audiobookshelf/package.nix | 17 ++++----
 3 files changed, 45 insertions(+), 23 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 827d094e52f0..eeb9bb8131fb 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -47,6 +47,8 @@
 
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
+- `audiobookshelf` has been updated to 3.0.0 which removes Legacy Auth Tokens, see [#4460](https://github.com/advplyr/audiobookshelf/discussions/4460) for details.
+
 - `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
 
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index 30d8d6e39dc5..73517a69f427 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -1,28 +1,49 @@
 {
-  src,
-  version,
+  fetchFromGitHub,
   routerBasePath,
 
-  buildNpmPackage,
-  nodejs,
+  stdenv,
+  fetchPnpmDeps,
+  pnpm,
+  pnpmConfigHook,
+  pnpmBuildHook,
+  nodejs_24,
 }:
-buildNpmPackage {
+stdenv.mkDerivation (finalAttrs: {
   pname = "audiobookshelf-client";
-  inherit src version nodejs;
+  version = "1.0.1";
 
-  sourceRoot = "${src.name}/client";
+  src = fetchFromGitHub {
+    owner = "audiobookshelf";
+    repo = "audiobookshelf-client-react";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AgS5IWV6s8KQGlZI/a+k9a+GHz8QaZ4YacbG/DaWBEs=";
+  };
 
-  npmDepsHash = "sha256-JcONKjgoReajl4KqrnjzTj5WMYdu4s6dGka274Kq51o=";
+  nativeBuildInputs = [
+    nodejs_24
+    pnpmConfigHook
+    pnpmBuildHook
+    pnpm
+  ];
 
-  env.ROUTER_BASE_PATH = routerBasePath;
-
-  npmRebuildFlags = [ "--ignore-scripts" ];
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-Wj4ExP3aisdaZo0JKeLhGFa4HknfFAxRaQsneTJjp3o=";
+  };
 
-  npmBuildScript = "generate";
+  env.ROUTER_BASE_PATH = routerBasePath;
 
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
index a8ed4c307d26..6413029ade47 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -18,16 +18,16 @@
 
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
 
@@ -72,6 +72,9 @@ buildNpmPackage (finalAttrs: {
     "--set"
     "SOURCE"
     "nixpkgs"
+    "--set"
+    "REACT_CLIENT_PATH"
+    "${finalAttrs.passthru.client}"
   ];
 
   preInstall = ''
@@ -93,10 +96,9 @@ buildNpmPackage (finalAttrs: {
 
     packageOut="$out/lib/node_modules/$(jq --raw-output '.name' package.json)"
 
-    mkdir -p "$packageOut"/{client,dist-server}
+    mkdir -p "$packageOut"/dist-server
     cp -r dist-server/{index.js,package.json,server} "$packageOut"/dist-server/
     cp -r node_modules package.json "$packageOut"/
-    cp -r ${finalAttrs.passthru.client} "$packageOut"/client/dist
 
     nodejsInstallExecutables
 
@@ -106,10 +108,7 @@ buildNpmPackage (finalAttrs: {
   disallowedReferences = [ finalAttrs.nodejs ];
 
   passthru = {
-    client = callPackage ./client.nix {
-      inherit (finalAttrs) src version nodejs;
-      inherit routerBasePath;
-    };
+    client = callPackage ./client.nix { inherit routerBasePath; };
     tests.basic = nixosTests.audiobookshelf;
     updateScript = nix-update-script { extraArgs = [ "--subpackage=client" ]; };
   };
