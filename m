From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] dart/flutter: enable strictDeps / structuredAttrs for helper derivations
Date: Thu, 26 Nov 2026 14:41:17 +0000
Message-ID: <593662.patch.b621866b03c9@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/b621866b03c929976b0ac69f59b9b52d115e34a5
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144117.9WBhx4n56ElCET2nx74erkdgnv_jevnSXb18lPLwMoU@z>

---
 .../dart/build-dart-application/default.nix   | 32 +++++---
 .../dart/pub2nix/package-config.nix           |  2 +
 .../dart/pub2nix/pubspec-lock.nix             | 19 +++--
 .../build-flutter-application.nix             | 76 ++++++++++++-------
 .../compilers/flutter/engine/tools.nix        | 15 +++-
 .../compilers/flutter/flutter-tools.nix       | 30 +++++---
 6 files changed, 112 insertions(+), 62 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index a1233007414c..d86a3255430e 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -75,6 +75,8 @@ lib.extendMkDerivation {
           lib.importJSON (
             runCommand "${lib.getName args}-pubspec-lock-json" {
               nativeBuildInputs = [ yq ];
+              strictDeps = true;
+              __structuredAttrs = true;
             } ''yq . '${autoPubspecLock}' > "$out"''
           ),
       ...
@@ -95,19 +97,25 @@ lib.extendMkDerivation {
           # https://github.com/dart-lang/pub/blob/e1fbda73d1ac597474b82882ee0bf6ecea5df108/lib/src/sdk/dart.dart#L80
           "dart" =
             name:
-            runCommand "dart-sdk-${name}" { passthru.packageRoot = "."; } ''
-              for path in '${dart}/pkg/${name}'; do
-                if [ -d "$path" ]; then
-                  ln -s "$path" "$out"
-                  break
+            runCommand "dart-sdk-${name}"
+              {
+                strictDeps = true;
+                __structuredAttrs = true;
+                passthru.packageRoot = ".";
+              }
+              ''
+                for path in '${dart}/pkg/${name}'; do
+                  if [ -d "$path" ]; then
+                    ln -s "$path" "$out"
+                    break
+                  fi
+                done
+
+                if[ ! -e "$out" ]; then
+                  echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
+                  exit 1
                 fi
-              done
-
-              if[ ! -e "$out" ]; then
-                echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
-                exit 1
-              fi
-            '';
+              '';
         }
         // sdkSourceBuilders;
       };
diff --git a/pkgs/build-support/dart/pub2nix/package-config.nix b/pkgs/build-support/dart/pub2nix/package-config.nix
index b38917f97eb6..d03e059656f8 100644
--- a/pkgs/build-support/dart/pub2nix/package-config.nix
+++ b/pkgs/build-support/dart/pub2nix/package-config.nix
@@ -29,6 +29,8 @@ in
     yq
   ];
 
+  strictDeps = true;
+
   __structuredAttrs = true;
 })
   ''
diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index 2a6973c90043..11041dc0e030 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -65,10 +65,16 @@ let
         sha256 = details.description.sha256;
       };
     in
-    runCommand "pub-${name}-${details.version}" { passthru.packageRoot = "."; } ''
-      mkdir -p "$out"
-      tar xf '${archive}' -C "$out"
-    '';
+    runCommand "pub-${name}-${details.version}"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+        passthru.packageRoot = ".";
+      }
+      ''
+        mkdir -p "$out"
+        tar xf '${archive}' -C "$out"
+      '';
 
   mkGitDependencySource =
     name: details:
@@ -101,7 +107,10 @@ let
       if lib.isDerivation src then
         src
       else
-        (runCommand "pub-${name}-${details.version}" { } ''cp -r '${src}' "$out"'')
+        (runCommand "pub-${name}-${details.version}" {
+          strictDeps = true;
+          __structuredAttrs = true;
+        } ''cp -r '${src}' "$out"'')
     ).overrideAttrs
       (
         {
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 53ad58b8b303..956189896700 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -88,11 +88,17 @@ lib.extendMkDerivation {
           # Instead, Flutter is patched to allow the path to the Dart binary used for
           # Pub commands to be overriden.
           export NIX_FLUTTER_PUB_DART="${
-            runCommand "dart-with-certs" { nativeBuildInputs = [ makeWrapper ]; } ''
-              mkdir -p "$out/bin"
-              makeWrapper ${flutter.dart}/bin/dart "$out/bin/dart" \
-                --add-flags "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt"
-            ''
+            runCommand "dart-with-certs"
+              {
+                nativeBuildInputs = [ makeWrapper ];
+                strictDeps = true;
+                __structuredAttrs = true;
+              }
+              ''
+                mkdir -p "$out/bin"
+                makeWrapper ${flutter.dart}/bin/dart "$out/bin/dart" \
+                  --add-flags "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt"
+              ''
           }/bin/dart"
 
           export HOME="$NIX_BUILD_TOP"
@@ -108,35 +114,47 @@ lib.extendMkDerivation {
           # https://github.com/dart-lang/pub/blob/68dc2f547d0a264955c1fa551fa0a0e158046494/lib/src/sdk/flutter.dart#L81
           "flutter" =
             name:
-            runCommand "flutter-sdk-${name}" { passthru.packageRoot = "."; } ''
-              for path in '${flutter}/packages/${name}' '${flutter}/bin/cache/pkg/${name}'; do
-                if [ -d "$path" ]; then
-                  ln -s "$path" "$out"
-                  break
+            runCommand "flutter-sdk-${name}"
+              {
+                strictDeps = true;
+                __structuredAttrs = true;
+                passthru.packageRoot = ".";
+              }
+              ''
+                for path in '${flutter}/packages/${name}' '${flutter}/bin/cache/pkg/${name}'; do
+                  if [ -d "$path" ]; then
+                    ln -s "$path" "$out"
+                    break
+                  fi
+                done
+
+                if [ ! -e "$out" ]; then
+                  echo 1>&2 'The Flutter SDK does not contain the requested package: ${name}!'
+                  exit 1
                 fi
-              done
-
-              if [ ! -e "$out" ]; then
-                echo 1>&2 'The Flutter SDK does not contain the requested package: ${name}!'
-                exit 1
-              fi
-            '';
+              '';
           # https://github.com/dart-lang/pub/blob/e1fbda73d1ac597474b82882ee0bf6ecea5df108/lib/src/sdk/dart.dart#L80
           "dart" =
             name:
-            runCommand "dart-sdk-${name}" { passthru.packageRoot = "."; } ''
-              for path in '${flutter.dart}/pkg/${name}'; do
-                if [ -d "$path" ]; then
-                  ln -s "$path" "$out"
-                  break
+            runCommand "dart-sdk-${name}"
+              {
+                strictDeps = true;
+                __structuredAttrs = true;
+                passthru.packageRoot = ".";
+              }
+              ''
+                for path in '${flutter.dart}/pkg/${name}'; do
+                  if [ -d "$path" ]; then
+                    ln -s "$path" "$out"
+                    break
+                  fi
+                done
+
+                if [ ! -e "$out" ]; then
+                  echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
+                  exit 1
                 fi
-              done
-
-              if [ ! -e "$out" ]; then
-                echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
-                exit 1
-              fi
-            '';
+              '';
         };
 
         # https://github.com/flutter/flutter/blob/edada7c56edf4a183c1735310e123c7f923584f1/packages/flutter_tools/lib/src/dart/pub.dart#L804
diff --git a/pkgs/development/compilers/flutter/engine/tools.nix b/pkgs/development/compilers/flutter/engine/tools.nix
index 4716324fe59b..789c57e8e6fb 100644
--- a/pkgs/development/compilers/flutter/engine/tools.nix
+++ b/pkgs/development/compilers/flutter/engine/tools.nix
@@ -112,6 +112,8 @@ in
               url = "https://chrome-infra-packages.appspot.com/client?platform=${stdenv-constants.platform}&version=git_revision:${cipdCommit}";
               hash = cipdHashes.${stdenv-constants.platform};
             };
+            strictDeps = true;
+            __structuredAttrs = true;
           }
           ''
             mkdir --parents $out/bin
@@ -149,10 +151,15 @@ in
 
   vpython =
     pythonPkg:
-    runCommand "vpython3" { } ''
-      mkdir --parents $out/bin
-      ln --symbolic ${pythonPkg}/bin/python $out/bin/vpython3
-    '';
+    runCommand "vpython3"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir --parents $out/bin
+        ln --symbolic ${pythonPkg}/bin/python $out/bin/vpython3
+      '';
 
   xcode-select = writeShellScriptBin "xcode-select" ''
     echo ${darwin.xcode}/Contents/Developer
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
index e99b347c69af..c92f7fe576a7 100644
--- a/pkgs/development/compilers/flutter/flutter-tools.nix
+++ b/pkgs/development/compilers/flutter/flutter-tools.nix
@@ -87,19 +87,25 @@ buildDartApplication.override { inherit dart; } {
     # https://github.com/dart-lang/pub/blob/e1fbda73d1ac597474b82882ee0bf6ecea5df108/lib/src/sdk/dart.dart#L80
     "dart" =
       name:
-      runCommand "dart-sdk-${name}" { passthru.packageRoot = "."; } ''
-        for path in '${dart}/pkg/${name}'; do
-          if [ -d "$path" ]; then
-            ln -s "$path" "$out"
-            break
-          fi
-        done
+      runCommand "dart-sdk-${name}"
+        {
+          strictDeps = true;
+          __structuredAttrs = true;
+          passthru.packageRoot = ".";
+        }
+        ''
+          for path in '${dart}/pkg/${name}'; do
+            if [ -d "$path" ]; then
+              ln -s "$path" "$out"
+              break
+            fi
+          done
 
-        if [ ! -e "$out" ]; then
-          echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
-          exit 1
-        fi
-      '';
+          if [ ! -e "$out" ]; then
+            echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
+            exit 1
+          fi
+        '';
   };
 
   inherit pubspecLock;
