From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dart: don't mess with nativeBuildInputs in $pname-package-config-with-root.json
Date: Sun, 13 Dec 2026 01:53:10 +0000
Message-ID: <601634.patch.10f9f4282283@nixpkgs.nixlore.dev>
In-Reply-To: <601634@nixpkgs.nixlore.dev>
References: <601634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601634/commits/10f9f4282283b962807eaab293be845979d1a991
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of adding yq and jq in the nativeBuildInputs of the package
config generator, directly use `lib.getExe buildPackages.{yq,jq}`
where needed.

this fixes scenarios where packages put yq-go in their nativeBuildInputs
and used it during their patch phase: before this change, both yq and
yq-go would be added to the path, resulting in either the (original)
patch phase or the (modified) install phase breaking. (the reason this
wasn't detected before is that the packages that needed to patch stuff
using yq-go instead did it in preBuild, which isn't executed when
generating package-config.json.)
---
 .../build-dart-application/generators.nix     | 15 ++++---------
 pkgs/by-name/da/dart_frog_cli/package.nix     |  8 +++----
 pkgs/by-name/ja/jaspr_cli/package.nix         | 14 ++++++------
 pkgs/by-name/me/melos/package.nix             |  9 +++++---
 pkgs/by-name/se/serverpod_cli/package.nix     | 22 +++++++++----------
 pkgs/by-name/we/webdev/package.nix            | 14 ++++++------
 pkgs/by-name/yu/yubioath-flutter/package.nix  |  2 --
 7 files changed, 39 insertions(+), 45 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
index 576f464de492..d922677b5a62 100644
--- a/pkgs/build-support/dart/build-dart-application/generators.nix
+++ b/pkgs/build-support/dart/build-dart-application/generators.nix
@@ -3,9 +3,8 @@
   stdenvNoCC,
   dart,
   dartHooks,
-  jq,
-  yq,
   cacert,
+  buildPackages,
 }:
 
 {
@@ -58,13 +57,7 @@ let
       // {
         name = "${name}-package-config-with-root.json";
 
-        nativeBuildInputs =
-          drvArgs.nativeBuildInputs or [ ]
-          ++ args.nativeBuildInputs or [ ]
-          ++ [
-            jq
-            yq
-          ];
+        nativeBuildInputs = drvArgs.nativeBuildInputs or [ ] ++ args.nativeBuildInputs or [ ];
 
         strictDeps = true;
 
@@ -85,8 +78,8 @@ let
           ''
             runHook preInstall
 
-            packageName="$(yq --raw-output .name pubspec.yaml)"
-            jq --arg name "$packageName" --arg languageVersion ${languageVersion} '.packages |= . + [{ name: $name, rootUri: "../", packageUri: "lib/", languageVersion: (if $languageVersion == "null" then null else $languageVersion end) }]' '${packageConfig}' > "$out"
+            packageName="$(${lib.getExe buildPackages.yq} --raw-output .name pubspec.yaml)"
+            ${lib.getExe buildPackages.jq} --arg name "$packageName" --arg languageVersion ${languageVersion} '.packages |= . + [{ name: $name, rootUri: "../", packageUri: "lib/", languageVersion: (if $languageVersion == "null" then null else $languageVersion end) }]' '${packageConfig}' > "$out"
             ${extraSetupCommands}
 
             runHook postInstall
diff --git a/pkgs/by-name/da/dart_frog_cli/package.nix b/pkgs/by-name/da/dart_frog_cli/package.nix
index 2a1700386d27..f4df96f1a5ac 100644
--- a/pkgs/by-name/da/dart_frog_cli/package.nix
+++ b/pkgs/by-name/da/dart_frog_cli/package.nix
@@ -18,6 +18,10 @@ buildDartApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/packages/dart_frog_cli";
 
+  postPatch = ''
+    rm pubspec_overrides.yaml
+  '';
+
   dartEntryPoints = {
     "bin/dart_frog" = "bin/dart_frog.dart";
   };
@@ -30,10 +34,6 @@ buildDartApplication (finalAttrs: {
 
   doInstallCheck = true;
 
-  preBuild = ''
-    rm pubspec_overrides.yaml
-  '';
-
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
     # If your tests.nix needs the package itself, pass finalAttrs.finalPackage
diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
index 4d0de72601e1..7bd288dec7b1 100644
--- a/pkgs/by-name/ja/jaspr_cli/package.nix
+++ b/pkgs/by-name/ja/jaspr_cli/package.nix
@@ -22,6 +22,13 @@ buildDartApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/packages/jaspr_cli";
 
+  # Remove the resolution: workspace section.
+  # Workspace dependencies break the Nix build which expects
+  # all dependencies to be resolved via the lockfile.
+  postPatch = ''
+    yq -i 'del(.resolution)' pubspec.yaml
+  '';
+
   dartEntryPoints = {
     "bin/jaspr" = "bin/jaspr.dart";
   };
@@ -36,13 +43,6 @@ buildDartApplication (finalAttrs: {
 
   doInstallCheck = true;
 
-  # Remove the resolution: workspace section.
-  # Workspace dependencies break the Nix build which expects
-  # all dependencies to be resolved via the lockfile.
-  preBuild = ''
-    yq -i 'del(.resolution)' pubspec.yaml
-  '';
-
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
 
diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
index 0f037b7f7f04..08f86878bae8 100644
--- a/pkgs/by-name/me/melos/package.nix
+++ b/pkgs/by-name/me/melos/package.nix
@@ -19,20 +19,23 @@ buildDartApplication (finalAttrs: {
     ./add-generic-main.patch
   ];
 
-  pubspecLock = lib.importJSON ./pubspec.lock.json;
-
   # hard code the path to the melos templates
-  preBuild = ''
+  postPatch = ''
     substituteInPlace packages/melos/lib/src/common/utils.dart \
       --replace-fail "final melosPackageFileUri = await Isolate.resolvePackageUri(melosPackageUri);" "return \"$out\";"
     substituteInPlace packages/melos/lib/src/common/utils.dart \
       --replace-fail "return p.normalize('\''${melosPackageFileUri!.toFilePath()}/../..');" " "
     substituteInPlace packages/melos/bin/melos.dart \
       --replace-fail "__NIX_MELOS_PACKAGE_ROOT__" "$out"
+  '';
+
+  preInstall = ''
     mkdir --parents $out
     cp --recursive packages/melos/templates $out/
   '';
 
+  pubspecLock = lib.importJSON ./pubspec.lock.json;
+
   passthru = {
     updateScript = {
       command = [
diff --git a/pkgs/by-name/se/serverpod_cli/package.nix b/pkgs/by-name/se/serverpod_cli/package.nix
index decf227d2b24..d87a281dfba6 100644
--- a/pkgs/by-name/se/serverpod_cli/package.nix
+++ b/pkgs/by-name/se/serverpod_cli/package.nix
@@ -20,6 +20,17 @@ buildDartApplication rec {
 
   sourceRoot = "${src.name}/tools/serverpod_cli";
 
+  postPatch = ''
+    # Set productionMode to true.
+    substituteInPlace lib/src/generated/version.dart \
+      --replace-fail "const productionMode = false;" "const productionMode = true;"
+
+    # Remove the dependency_overrides section.
+    # Relative path overrides in the monorepo break the Nix build which expects
+    # all dependencies to be resolved via the lockfile.
+    yq -i 'del(.dependency_overrides)' pubspec.yaml
+  '';
+
   dartEntryPoints = {
     "bin/serverpod" = "bin/serverpod_cli.dart";
   };
@@ -37,17 +48,6 @@ buildDartApplication rec {
 
   versionCheckKeepEnvironment = "HOME";
 
-  preBuild = ''
-    # Set productionMode to true.
-    substituteInPlace lib/src/generated/version.dart \
-      --replace-fail "const productionMode = false;" "const productionMode = true;"
-
-    # Remove the dependency_overrides section.
-    # Relative path overrides in the monorepo break the Nix build which expects
-    # all dependencies to be resolved via the lockfile.
-    yq -i 'del(.dependency_overrides)' pubspec.yaml
-  '';
-
   passthru.updateScript = ./update.sh;
 
   meta = {
diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
index 249923ca674a..f751551a5642 100644
--- a/pkgs/by-name/we/webdev/package.nix
+++ b/pkgs/by-name/we/webdev/package.nix
@@ -20,6 +20,13 @@ buildDartApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/webdev";
 
+  # Remove the dev_dependencies section.
+  # Relative path overrides in the monorepo break the Nix build which expects
+  # all dependencies to be resolved via the lockfile.
+  postPatch = ''
+    yq -i 'del(.dev_dependencies)' pubspec.yaml
+  '';
+
   dartEntryPoints = {
     "bin/webdev" = "bin/webdev.dart";
   };
@@ -34,13 +41,6 @@ buildDartApplication (finalAttrs: {
 
   doInstallCheck = true;
 
-  # Remove the dev_dependencies section.
-  # Relative path overrides in the monorepo break the Nix build which expects
-  # all dependencies to be resolved via the lockfile.
-  preBuild = ''
-    yq -i 'del(.dev_dependencies)' pubspec.yaml
-  '';
-
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
 
diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index 000840a1551f..201e556635d6 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -31,8 +31,6 @@ flutter347.buildFlutterApplication (finalAttrs: {
   gitHashes.window_manager = "sha256-WKcNwEOthXj1S2lKlpdhy+r8JZslVqhwY2ywXeTSBEs=";
 
   postPatch = ''
-    rm -f pubspec.lock
-
     substituteInPlace linux/CMakeLists.txt \
       --replace-fail "../build/linux/helper" "${finalAttrs.passthru.helper}/libexec/helper"
   '';
