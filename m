From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] immich: 3.4.3 -> 4.0.0
Date: Wed, 16 Dec 2026 19:15:23 +0000
Message-ID: <603364.patch.b3d1fc9a3d90@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364/commits/b3d1fc9a3d9053d8eac281e77b8fa79d3c7aec5e
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix    | 48 +++++++++----------
 .../web-apps/immich-vectorchord-reindex.nix   |  2 +-
 nixos/tests/web-apps/immich.nix               |  2 +-
 pkgs/by-name/im/immich-ml/immich-model.nix    |  6 +--
 pkgs/by-name/im/immich/package.nix            | 45 ++++++++++-------
 5 files changed, 56 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 67d0be54b965..7e4894cdd247 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -136,7 +136,7 @@ in
       type = types.submodule { freeformType = types.attrsOf types.str; };
       default = { };
       example = {
-        IMMICH_LOG_LEVEL = "verbose";
+        IMMICH_CONFIG_LOGGING_LEVEL = "verbose";
       };
       description = ''
         Extra configuration environment variables. Refer to the [documentation](https://immich.app/docs/install/environment-variables) for options tagged with 'server', 'api' or 'microservices'.
@@ -197,35 +197,31 @@ in
     };
 
     settings = mkOption {
-      default = null;
       description = ''
         Configuration for Immich.
         See <https://immich.app/docs/install/config-file/> or navigate to
         <https://my.immich.app/admin/system-settings> for
         options and defaults.
-        Setting it to `null` allows configuring Immich in the web interface.
         You can load secret values from a file in this configuration by setting `somevalue._secret = "/path/to/file"` instead of setting `somevalue` directly.
       '';
-      type = types.nullOr (
-        types.submodule {
-          freeformType = format.type;
-          options = {
-            newVersionCheck.enabled = mkOption {
-              type = types.bool;
-              default = false;
-              description = ''
-                Check for new versions.
-                This feature relies on periodic communication with github.com.
-              '';
-            };
-            server.externalDomain = mkOption {
-              type = types.str;
-              default = "";
-              description = "Domain for publicly shared links, including `http(s)://`.";
-            };
+      type = types.submodule {
+        freeformType = format.type;
+        options = {
+          newVersionCheck.enabled = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Check for new versions.
+              This feature relies on periodic communication with github.com.
+            '';
           };
-        }
-      );
+          server.externalDomain = mkOption {
+            type = types.str;
+            default = "";
+            description = "Domain for publicly shared links, including `http(s)://`.";
+          };
+        };
+      };
     };
 
     machine-learning = {
@@ -429,13 +425,11 @@ in
         IMMICH_HOST = cfg.host;
         IMMICH_PORT = toString cfg.port;
         IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
-        IMMICH_MACHINE_LEARNING_URL = "http://${
+        IMMICH_CONFIG_MACHINE_LEARNING_URLS = "http://${
           # The host may be "" (representing all interfaces), in which case we
           # should replace it with localhost to form a valid URL
           if cfg.machine-learning.host == "" then "localhost" else cfg.machine-learning.host
         }:${toString cfg.machine-learning.port}";
-      }
-      // lib.optionalAttrs (cfg.settings != null) {
         IMMICH_CONFIG_FILE = "/run/immich/config.json";
       };
 
@@ -463,9 +457,11 @@ in
         # gzip and pg_dumpall are used by the backup service
         pkgs.gzip
         cfg.database.package
+        # FUTO backups needs restic
+        cfg.package.restic
       ];
 
-      preStart = mkIf (cfg.settings != null) secretsReplacement.script;
+      preStart = secretsReplacement.script;
 
       serviceConfig = commonServiceConfig // {
         LoadCredential = secretsReplacement.credentials;
diff --git a/nixos/tests/web-apps/immich-vectorchord-reindex.nix b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
index c709b873fbcb..5946307c22a1 100644
--- a/nixos/tests/web-apps/immich-vectorchord-reindex.nix
+++ b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
@@ -14,7 +14,7 @@
 
       services.immich = {
         enable = true;
-        environment.IMMICH_LOG_LEVEL = "verbose";
+        environment.IMMICH_CONFIG_LOGGING_LEVEL = "verbose";
       };
 
       services.postgresql.extensions = lib.mkForce (
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index ed45621924da..4e697251e812 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -16,7 +16,7 @@
 
       services.immich = {
         enable = true;
-        environment.IMMICH_LOG_LEVEL = "verbose";
+        environment.IMMICH_CONFIG_LOGGING_LEVEL = "verbose";
         host = ""; # all interfaces (example from module option)
         settings = {
           backup.database = {
diff --git a/pkgs/by-name/im/immich-ml/immich-model.nix b/pkgs/by-name/im/immich-ml/immich-model.nix
index 9cd2e6f0a14f..005be7df2bc8 100644
--- a/pkgs/by-name/im/immich-ml/immich-model.nix
+++ b/pkgs/by-name/im/immich-ml/immich-model.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "immich-model";
-  version = "0-unstable-2026-10-20";
+  version = "0-unstable-2026-11-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "immich-app";
     repo = "ml-models";
-    rev = "a1eeff2c2118d76067efecf4cc4630998eac519a";
-    hash = "sha256-q6J+QxyqQACkjoqEQk4YoKR0eP8vSzkihu5R+5oTXE0=";
+    rev = "0de5234e6cc35ebc24edf6251e151df784559cb9";
+    hash = "sha256-uTMvd6ST0pC2IRWGv/GB/c6bYlklrCEIGLyRcc4aR60=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index ea63e9393add..3ccccc26331d 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -4,11 +4,11 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_12,
   python3,
   nodejs,
-  node-gyp,
   runCommand,
+  rustPlatform,
   nix-update-script,
   nixosTests,
   immich-ml,
@@ -34,12 +34,13 @@
   pango,
   perl,
   pixman,
+  restic,
   runtimeShellPackage,
   vips,
   buildPackages,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 
   esbuild' = buildPackages.esbuild.override {
     buildGoModule =
@@ -112,7 +113,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.4.3";
+  version = "4.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -121,19 +122,35 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VRvivPBG5gx8EoJo5wVnWssHW7NoGYAgotaezHrGM5k=";
+    hash = "sha256-NfzI++Jtn06baiAoOML4N89Tne2g+TMTPY5U9a+haHo=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-dDGolfTZ8sa/MXsjcVEYxaBV5DRAdmMukAMDw9qvEj4=";
+    hash = "sha256-zt4C/JcFldbZKox57ESXHkt95+ONMqaHzzUO19j128s=";
+  };
+
+  cargoRoot = "native";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-AgCk9zjWUhJfFvw5TWCcPWQlW6/LdRJbLNWKEvYTqTg=";
   };
 
   postPatch = ''
     substituteInPlace server/src/services/database-backup.service.ts \
       --replace-fail '`/usr/lib/postgresql/''${databaseMajorVersion}/bin/''${bin}`' '`''${bin}`'
+    # Disable builds for better-sqlite3.
+    # Only needed by @futo-org/backups-orchestrator-api for migrations from old versions
+    # that immich never used.
+    substituteInPlace pnpm-workspace.yaml \
+      --replace-fail 'better-sqlite3: true' 'better-sqlite3: false'
   '';
 
   nativeBuildInputs = [
@@ -145,7 +162,10 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm
     python3
     makeWrapper
-    node-gyp # for building node_modules/sharp from source
+    # rust needed for building `native`
+    rustPlatform.rust.cargo
+    rustPlatform.rust.rustc
+    rustPlatform.cargoSetupHook
   ];
 
   buildInputs = [
@@ -161,18 +181,13 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     pango
     pixman
-    # Required for sharp
+    # Required for native module
     vips
     # Required for some packages in node_modules
     runtimeShellPackage
   ];
 
-  env.SHARP_FORCE_GLOBAL_LIBVIPS = 1;
   env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
-  # fix for node-gyp, see https://github.com/nodejs/node-gyp/issues/1191#issuecomment-301243919
-  env.npm_config_nodedir = nodejs;
-  # Prevent Python (via node-gyp) from writing bytecode to ensure build determinism
-  env.PYTHONDONTWRITEBYTECODE = "1";
 
   buildPhase = ''
     runHook preBuild
@@ -191,9 +206,6 @@ stdenv.mkDerivation (finalAttrs: {
     # upstream uses pnpm deploy to build their docker images
     pnpm --filter immich deploy --prod --no-optional "$packageOut"
 
-    # build sharp from source
-    pnpm --dir "$packageOut/node_modules/sharp" exec npm run build
-
     # remove build artifacts that bloat the closure
     find "$packageOut/node_modules" \( \
       -name config.gypi \
@@ -247,6 +259,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit
       geodata
       pnpm
+      restic
       ;
   };
 
