From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: fix static builds
Date: Sat, 19 Dec 2026 05:22:21 +0000
Message-ID: <604523.patch.5c38ed75e1ed@nixpkgs.nixlore.dev>
In-Reply-To: <604523@nixpkgs.nixlore.dev>
References: <604523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604523/commits/5c38ed75e1ed9fddea1ffe83cf48dcd41ea845b9
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/web/nodejs/nodejs.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 3f61ac971d3e..feb32e9e8685 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -234,7 +234,9 @@ let
 
       allSharedLibDeps = sharedLibDeps // lib.optionalAttrs self.doCheck sharedCheckLibDeps;
       pkgConfigSystemLibInputs =
-        finalAttrs.buildInputs ++ lib.optionals self.doCheck finalAttrs.checkInputs;
+        finalAttrs.buildInputs
+        ++ (finalAttrs.propagatedBuildInputs or [ ])
+        ++ lib.optionals self.doCheck finalAttrs.checkInputs;
     in
     {
       inherit pname version;
@@ -302,7 +304,8 @@ let
         "npm"
       ]
       ++ lib.optional bundlesCorepack "corepack"
-      ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ "dev" ];
+      # Keep the inputs propagated by pkgsStatic out of the runtime closure.
+      ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform || stdenv.hostPlatform.isStatic) "dev";
       setOutputFlags = false;
       moveToDev = false;
 
@@ -326,6 +329,10 @@ let
         "--emulator=${emulator}"
       ]
       ++ lib.optional useSharedTemporal "--v8-enable-temporal-support"
+      ++ lib.optionals stdenv.hostPlatform.isStatic [
+        "--fully-static"
+        "--shared-brotli-libname=brotlidec,brotlienc,brotlicommon"
+      ]
       ++ lib.optionals (stdenv.hostPlatform.isRiscV64 && lib.versionAtLeast version "26") [
         # V8's Maglev riscv64 backend references an undefined
         # MacroAssembler::FloatMinMaxHelper<double>, breaking mksnapshot linking.
@@ -338,6 +345,8 @@ let
       configurePlatforms = [ ];
 
       dontDisableStatic = true;
+      # GYP treats --disable-shared as a filename.
+      ${if stdenv.hostPlatform.isStatic then "dontAddStaticConfigureFlags" else null} = true;
 
       configureScript = "${python3.pythonOnBuildForHost.interpreter} configure.py";
 
@@ -391,9 +400,12 @@ let
       # test-addons, jstest and others) target are not included in the tarball.
       # Run test targets that do not require network access.
       checkTarget = lib.concatStringsSep " " (
-        [
+        # Native add-ons are shared objects.
+        lib.optionals (!stdenv.hostPlatform.isStatic) [
           "build-js-native-api-tests"
           "build-node-api-tests"
+        ]
+        ++ [
           "tooltest"
           "cctest"
         ]
@@ -457,6 +469,12 @@ let
               # Doesn't work in sandbox on x86_64.
               "test-dns-set-default-order"
             ]
+            # Static musl's dlopen error omits the module filename.
+            ++ lib.optionals (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMusl) [
+              "test-module-loading-error.js"
+              "test-module-loading.js"
+              "test-process-dlopen-error-message-crash.js"
+            ]
             # These network/fetch/inspector tests fail on riscv64
             ++ lib.optionals (majorVersion == "24" && stdenv.hostPlatform.isRiscV64) [
               "test-fetch"
