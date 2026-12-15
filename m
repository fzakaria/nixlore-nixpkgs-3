From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] repath-studio: move heavy unit tests to passthru
Date: Tue, 15 Dec 2026 21:32:38 +0000
Message-ID: <602965.patch.6b47eb7a2507@nixpkgs.nixlore.dev>
In-Reply-To: <602965@nixpkgs.nixlore.dev>
References: <602965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602965/commits/6b47eb7a250714c596edecc9fafb7e7f20d8a871
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit de402129a9780b6915f2fccdd2a6db51b5e546bd)
---
 pkgs/by-name/re/repath-studio/package.nix | 59 ++++++++++++++++-------
 1 file changed, 41 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 01de98d1bcbe..4336d61d4dfd 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -148,7 +148,7 @@ buildNpmPackage (finalAttrs: {
           mkdir -p $out/Applications
           cp -r "dist/mac"*"/Repath Studio.app" "$out/Applications"
           makeWrapper "$out/Applications/Repath Studio.app/Contents/MacOS/Repath Studio" "$out/bin/repath-studio" \
-            --prefix PATH : ${lib.makeBinPath [ python3 ]} \
+            --prefix PATH : ${lib.makeBinPath [ python3 ]}
         ''
       else
         # bash
@@ -169,22 +169,8 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  nativeCheckInputs = lib.optionals finalAttrs.doCheck [
-    writableTmpDirAsHomeHook
-    xvfb-run
-  ];
-
-  # chromium package not available for darwin
-  doCheck = stdenv.hostPlatform.isLinux;
-  checkPhase = lib.optionalString finalAttrs.doCheck /* sh */ ''
-    runHook preCheck
-    export ELECTRON_OVERRIDE_DIST_PATH="$electron_dist"
-    export PUPPETEER_EXECUTABLE_PATH=${chromium}/bin/chromium
-    export CHROME_BIN=${chromium}/bin/chromium
-    npm run test
-    unset ELECTRON_OVERRIDE_DIST_PATH
-    runHook postCheck
-  '';
+  # heavy karma unit tests are moved to passthru.tests.unit
+  doCheck = false;
 
   desktopItems = [
     (makeDesktopItem {
@@ -272,7 +258,44 @@ buildNpmPackage (finalAttrs: {
 
     updateScript = ./update.sh;
     inherit jediSrc parsoSrc;
-    tests = { inherit (nixosTests) repath-studio; };
+    # chromium is unavailable on Darwin, and firefox/electron cannot run in the macOS nix sandbox
+    ${if stdenv.hostPlatform.isLinux then "tests" else null} = {
+      inherit (nixosTests) repath-studio;
+      unit = finalAttrs.finalPackage.overrideAttrs (prev: {
+        pname = "${prev.pname}-karma-tests";
+
+        nativeCheckInputs = [
+          writableTmpDirAsHomeHook
+          xvfb-run
+        ];
+
+        dontBuild = true;
+        dontInstall = true;
+        dontFixup = true;
+        doCheck = true;
+
+        checkPhase = /* sh */ ''
+          runHook preCheck
+
+          electron_dist="$(mktemp -d)"
+          cp -r ${electron.dist}/. "$electron_dist"
+          chmod -R u+w "$electron_dist"
+
+          export ELECTRON_OVERRIDE_DIST_PATH="$electron_dist"
+          export PUPPETEER_EXECUTABLE_PATH=${lib.getExe chromium}
+          export CHROME_BIN=${lib.getExe chromium}
+          npm run test
+          unset ELECTRON_OVERRIDE_DIST_PATH
+
+          mkdir -p "$out"
+          if [ -d target/junit ]; then
+            cp -r target/junit "$out/"
+          fi
+
+          runHook postCheck
+        '';
+      });
+    };
   };
 
   meta = {
