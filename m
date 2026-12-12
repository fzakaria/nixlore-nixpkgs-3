From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: 3.2.0 -> 3.4.0
Date: Sat, 12 Dec 2026 17:34:13 +0000
Message-ID: <601436.patch.87a4ce5f0a5f@nixpkgs.nixlore.dev>
In-Reply-To: <601436@nixpkgs.nixlore.dev>
References: <601436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601436/commits/87a4ce5f0a5f675813c09f428c57985bcc3bfea3
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upstream version comes with -desktop app, which we now have to
explicitly ignore.

Assisted-by: Codex, GPT-6.1-Sol high
---
 nixos/tests/aurral.nix             |  1 +
 pkgs/by-name/au/aurral/package.nix | 31 ++++++++++++++++++++++--------
 2 files changed, 24 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
index 4a3019fe73ee..49e357629b1b 100644
--- a/nixos/tests/aurral.nix
+++ b/nixos/tests/aurral.nix
@@ -29,6 +29,7 @@
     machine.wait_for_open_port(3001)
 
     machine.succeed('curl --fail http://localhost:3001/api/health')
+    machine.succeed('curl --fail http://localhost:3001/')
 
     api = "http://localhost:3001/api"
     credentials = json.dumps({"authUser": "admin", "authPassword": "test-password"})
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index e152fbbf65e3..d452fbcec139 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aurral";
-  version = "3.2.0";
+  version = "3.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,17 +42,29 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F8Ua3NhkTB/4wkDq56R9nvGYRG4nKlldDfor9Gxf43w=";
+    hash = "sha256-BCPdf6MSHiJ/GS5tbItatyul8BhM+1dr8b7kvJfIR4A=";
   };
 
-  postPatch = relaxNodeVersion;
+  postPatch = relaxNodeVersion + ''
+    # One generated slskd test executable still uses an impure shebang.
+    substituteInPlace .tests/download/managed-slskd.test.ts \
+      --replace-fail '#!/usr/bin/env node' '#!${lib.getExe nodejs_26}'
+  '';
+
+  # The server does not need Electron or the desktop installers.
+  pnpmWorkspaces = [ "!aurral-desktop" ];
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
     inherit pnpm;
     postPatch = relaxNodeVersion;
     fetcherVersion = 5;
-    hash = "sha256-4x70UJyASgVsSnN354ACRIuNCh2+4yyU8HqJ22YDI7w=";
+    hash = "sha256-ZDtYGIRX2VULi1zzVmgM1/TVpKi/v4UcUMSvjgs/oYE=";
   };
 
   nativeBuildInputs = [
@@ -63,12 +75,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-    pnpm rebuild
+    pnpm --filter='!aurral-desktop' rebuild
     pnpm --filter aurral-frontend run build
+    pnpm run build:backend
     runHook postBuild
   '';
 
   env.VITE_APP_VERSION = finalAttrs.version;
+  env.pnpm_config_verify_deps_before_run = "false";
   env.LD_LIBRARY_PATH = lib.makeLibraryPath [ sqlite ];
   env.FONTCONFIG_FILE = makeFontsConf {
     fontDirectories = [
@@ -118,6 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     cat > $out/bin/aurral <<EOL
     #!${runtimeShell} -e
     export LD_PRELOAD=${lib.getLib jemalloc}/lib/libjemalloc.so
+    export MALLOC_CONF="\''${MALLOC_CONF:-narenas:2,background_thread:true,dirty_decay_ms:1000,muzzy_decay_ms:0}"
     export LD_LIBRARY_PATH=${
       lib.makeLibraryPath [
         sqlite
@@ -139,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
         exec node $out/lib/aurral/backend/scripts/resetAdminPassword.ts "\$@"
         ;;
         server|"")
-        exec node --max-semi-space-size=4 $out/lib/aurral/backend/server.ts
+        exec node --max-semi-space-size=4 --optimize-for-size $out/lib/aurral/backend/dist/server.mjs
         ;;
         -h|--help|*)
         echo "Usage: (server|resetAdminPassword)"
@@ -154,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = nixosTests.aurral;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
   };
 
   meta = {
