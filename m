From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dart: remove some handwritten dart/flutter update scripts
Date: Sun, 13 Dec 2026 01:53:12 +0000
Message-ID: <601634.patch.f25610c84de1@nixpkgs.nixlore.dev>
In-Reply-To: <601634@nixpkgs.nixlore.dev>
References: <601634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601634/commits/f25610c84de15b2c64cbc04aea25a2effbd92bb6
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update dart & flutter packages to either combine their existing update
script with dartUpdateScript, or to replace/delete it completely in
favor of dartUpdateScript.

i used github code search to find buildDart/FlutterApplication calls
that had an `updateScript =` line, but might have missed some (although
note that i've also left some alone as i couldn't be certain their
existing script was actually equivalent to dartUpdateScript)
---
 pkgs/by-name/al/alisthelper/package.nix       | 27 +-----
 pkgs/by-name/bu/butterfly/package.nix         | 49 ++--------
 pkgs/by-name/co/convertall/package.nix        | 25 -----
 pkgs/by-name/cw/cwtch-ui/package.nix          | 36 --------
 pkgs/by-name/da/dart-sass/package.nix         |  7 +-
 pkgs/by-name/da/dart-sass/update.sh           | 16 ----
 pkgs/by-name/da/dart_frog_cli/package.nix     | 11 ++-
 pkgs/by-name/da/dart_frog_cli/update.nix      | 64 -------------
 pkgs/by-name/fi/finamp/package.nix            | 37 +-------
 .../fl/flet-client-flutter/package.nix        | 26 +-----
 .../flet-client-flutter/update-lockfiles.py   | 42 ---------
 pkgs/by-name/fv/fvm/package.nix               | 25 -----
 pkgs/by-name/go/gopeed/package.nix            | 12 ++-
 pkgs/by-name/go/gopeed/update.sh              | 23 -----
 pkgs/by-name/in/interstellar/package.nix      | 36 --------
 pkgs/by-name/in/intiface-central/package.nix  |  2 -
 pkgs/by-name/in/intiface-central/update.sh    | 20 ----
 pkgs/by-name/ja/jaspr_cli/package.nix         | 12 ++-
 pkgs/by-name/ja/jaspr_cli/update.nix          | 64 -------------
 pkgs/by-name/ka/kazumi/package.nix            | 22 +----
 pkgs/by-name/ke/kelivo/package.nix            |  2 -
 pkgs/by-name/ke/kelivo/update.sh              | 29 ------
 pkgs/by-name/ma/mangayomi/package.nix         | 11 ++-
 pkgs/by-name/ma/mangayomi/update.sh           | 22 -----
 pkgs/by-name/me/melos/package.nix             | 13 +--
 pkgs/by-name/me/melos/update.sh               | 91 -------------------
 pkgs/by-name/mh/mhabit/package.nix            | 36 --------
 pkgs/by-name/mo/mono_repo/package.nix         | 12 ++-
 pkgs/by-name/mo/mono_repo/update.nix          | 61 -------------
 pkgs/by-name/mu/musicpod/package.nix          | 36 --------
 pkgs/by-name/on/oneanime/package.nix          | 36 --------
 pkgs/by-name/pa/pana/package.nix              |  1 -
 pkgs/by-name/pa/pana/update.nix               | 61 -------------
 pkgs/by-name/pr/protoc-gen-dart/package.nix   | 22 +----
 pkgs/by-name/pr/proxypin/package.nix          | 25 ++---
 pkgs/by-name/re/recon/package.nix             |  3 -
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |  3 -
 pkgs/by-name/sa/saber/package.nix             | 35 -------
 pkgs/by-name/se/server-box/package.nix        | 36 --------
 pkgs/by-name/se/serverpod_cli/package.nix     |  2 -
 pkgs/by-name/se/serverpod_cli/update.sh       | 56 ------------
 pkgs/by-name/si/sideswap/package.nix          | 42 +--------
 pkgs/by-name/si/simple-live-app/package.nix   |  2 -
 pkgs/by-name/si/simple-live-app/update.sh     | 34 -------
 pkgs/by-name/sl/sly/package.nix               | 25 -----
 pkgs/by-name/tt/tts-mod-vault/package.nix     | 25 -----
 pkgs/by-name/un/unsure/package.nix            |  8 +-
 pkgs/by-name/un/unsure/update.sh              | 26 ------
 pkgs/by-name/vs/vscode-runner/package.nix     |  2 -
 pkgs/by-name/vs/vscode-runner/update.sh       | 34 -------
 pkgs/by-name/we/webdev/package.nix            | 12 ++-
 pkgs/by-name/we/webdev/update.nix             | 64 -------------
 pkgs/by-name/wi/windsend/package.nix          |  2 -
 pkgs/by-name/wi/windsend/update.sh            | 32 -------
 pkgs/by-name/yu/yubioath-flutter/package.nix  | 29 ++----
 55 files changed, 122 insertions(+), 1364 deletions(-)
 delete mode 100644 pkgs/by-name/da/dart_frog_cli/update.nix
 delete mode 100644 pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py
 delete mode 100755 pkgs/by-name/go/gopeed/update.sh
 delete mode 100755 pkgs/by-name/in/intiface-central/update.sh
 delete mode 100644 pkgs/by-name/ja/jaspr_cli/update.nix
 delete mode 100755 pkgs/by-name/ke/kelivo/update.sh
 delete mode 100755 pkgs/by-name/ma/mangayomi/update.sh
 delete mode 100755 pkgs/by-name/me/melos/update.sh
 delete mode 100644 pkgs/by-name/mo/mono_repo/update.nix
 delete mode 100644 pkgs/by-name/pa/pana/update.nix
 delete mode 100755 pkgs/by-name/se/serverpod_cli/update.sh
 delete mode 100755 pkgs/by-name/si/simple-live-app/update.sh
 delete mode 100755 pkgs/by-name/un/unsure/update.sh
 delete mode 100755 pkgs/by-name/vs/vscode-runner/update.sh
 delete mode 100644 pkgs/by-name/we/webdev/update.nix
 delete mode 100755 pkgs/by-name/wi/windsend/update.sh

diff --git a/pkgs/by-name/al/alisthelper/package.nix b/pkgs/by-name/al/alisthelper/package.nix
index 9c0b0fa4b7a0..9630e2bd3ad3 100644
--- a/pkgs/by-name/al/alisthelper/package.nix
+++ b/pkgs/by-name/al/alisthelper/package.nix
@@ -5,9 +5,7 @@
   copyDesktopItems,
   libayatana-appindicator,
   makeDesktopItem,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
+  dartUpdateScript,
   nix-update-script,
 }:
 
@@ -48,25 +46,10 @@ flutter341.buildFlutterApplication (finalAttrs: {
     install -D assets/alisthelper.png $out/share/icons/alisthelper.png
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { extraArgs = [ "--version=branch" ]; })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "alisthelper.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-    ];
+  passthru.updateScript = dartUpdateScript {
+    updater = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index e963f3fa5aec..48d0f34049f8 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -2,11 +2,8 @@
   lib,
   flutter347,
   fetchFromGitHub,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
+  dartUpdateScript,
   gitUpdater,
-  dart,
 }:
 
 flutter347.buildFlutterApplication (finalAttrs: {
@@ -30,45 +27,11 @@ flutter347.buildFlutterApplication (finalAttrs: {
     cp -r linux/debian/usr/share $out/share
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          strictDeps = true;
-          __structuredAttrs = true;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/app/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (
-        (gitUpdater {
-          ignoredVersions = ".*(rc|beta).*";
-          rev-prefix = "v";
-        })
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "butterfly.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
+  passthru.updateScript = dartUpdateScript {
+    updater = gitUpdater {
+      ignoredVersions = ".*(rc|beta).*";
+      rev-prefix = "v";
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/co/convertall/package.nix b/pkgs/by-name/co/convertall/package.nix
index 4f9aad5e7384..0fca0f393764 100644
--- a/pkgs/by-name/co/convertall/package.nix
+++ b/pkgs/by-name/co/convertall/package.nix
@@ -2,10 +2,6 @@
   lib,
   flutter341,
   fetchFromGitHub,
-  runCommand,
-  nix-update-script,
-  yq-go,
-  _experimental-update-script-combinators,
 }:
 
 flutter341.buildFlutterApplication rec {
@@ -21,27 +17,6 @@ flutter341.buildFlutterApplication rec {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "convertall.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-    ];
-  };
-
   meta = {
     homepage = "https://convertall.bellz.org";
     description = "Graphical unit converter";
diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index 8d1e2993e121..cf63507d0d6e 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -4,11 +4,6 @@
   flutter344,
   lib,
   tor,
-  _experimental-update-script-combinators,
-  nix-update-script,
-  runCommand,
-  yq-go,
-  dart,
 }:
 
 flutter344.buildFlutterApplication (finalAttrs: {
@@ -47,37 +42,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
       --replace-fail PREFIX "$out"
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "cwtch-ui.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     description = "Messaging app built on the cwtch decentralized, privacy-preserving, multi-party messaging protocol";
     homepage = "https://cwtch.im/";
diff --git a/pkgs/by-name/da/dart-sass/package.nix b/pkgs/by-name/da/dart-sass/package.nix
index ae2321691356..ef5eb058871c 100644
--- a/pkgs/by-name/da/dart-sass/package.nix
+++ b/pkgs/by-name/da/dart-sass/package.nix
@@ -9,6 +9,7 @@
   dart-sass,
   runCommand,
   writeText,
+  dartUpdateScript,
 }:
 
 let
@@ -55,7 +56,11 @@ buildDartApplication rec {
 
   passthru = {
     inherit embedded-protocol-version embedded-protocol;
-    updateScript = ./update.sh;
+
+    updateScript = dartUpdateScript {
+      updater = ./update.sh;
+    };
+
     tests = {
       version = testers.testVersion {
         package = dart-sass;
diff --git a/pkgs/by-name/da/dart-sass/update.sh b/pkgs/by-name/da/dart-sass/update.sh
index 595349e1387c..d507c8041d2c 100755
--- a/pkgs/by-name/da/dart-sass/update.sh
+++ b/pkgs/by-name/da/dart-sass/update.sh
@@ -27,19 +27,3 @@ update-source-version dart-sass "$dart_sass_version"
 update-source-version dart-sass "$embedded_protocol_version" \
   --version-key=embedded-protocol-version \
   --source-key=embedded-protocol
-
-TMPDIR="$(mktemp -d)"
-cd "$TMPDIR"
-
-src="$(nix-build --no-link "$NIXPKGS_DIR" -A dart-sass.src)"
-cp $src/pubspec.* .
-
-# Maybe one day upstream will ship a pubspec.lock,
-# until then we must generate a fresh one
-if ! test -f pubspec.lock; then
-  dart pub update
-fi
-
-yq . pubspec.lock > "$PACKAGE_DIR/pubspec.lock.json"
-
-rm -rf "$TMPDIR"
diff --git a/pkgs/by-name/da/dart_frog_cli/package.nix b/pkgs/by-name/da/dart_frog_cli/package.nix
index f4df96f1a5ac..6241bc473d50 100644
--- a/pkgs/by-name/da/dart_frog_cli/package.nix
+++ b/pkgs/by-name/da/dart_frog_cli/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   versionCheckHook,
   callPackage,
+  dartUpdateScript,
+  nix-update-script,
 }:
 buildDartApplication (finalAttrs: {
   pname = "dart_frog_cli";
@@ -35,7 +37,14 @@ buildDartApplication (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = lib.getExe (callPackage ./update.nix { });
+    updateScript = dartUpdateScript {
+      updater = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          ''${finalAttrs.pname}-v([0-9.]+(:?\\+[0-9]+)?)''
+        ];
+      };
+    };
     # If your tests.nix needs the package itself, pass finalAttrs.finalPackage
     tests = callPackage ./tests.nix { };
   };
diff --git a/pkgs/by-name/da/dart_frog_cli/update.nix b/pkgs/by-name/da/dart_frog_cli/update.nix
deleted file mode 100644
index f41d0f2cab26..000000000000
--- a/pkgs/by-name/da/dart_frog_cli/update.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  writeShellApplication,
-  common-updater-scripts,
-  nix-update,
-  yq-go,
-  dart,
-  nix,
-}:
-let
-  name = "update-dart_frog_cli";
-  packageName = "dart_frog_cli";
-  packageDir = toString ./.;
-in
-writeShellApplication {
-  inherit name;
-  runtimeInputs = [
-    common-updater-scripts
-    nix-update
-    yq-go
-    dart
-    nix
-  ];
-  text = ''
-    pname="''${UPDATE_NIX_PNAME:-${packageName}}"
-
-    main() {
-      old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
-      new_version=$(get_version)
-      if [[ "$new_version" == "$old_version" ]]; then
-        exit 0
-      fi
-      generate_lockfile
-    }
-
-    get_version() {
-      nix-instantiate --raw --eval --strict -A "$pname.version"
-    }
-
-    generate_lockfile() {
-      tmp_dir=$(mktemp -d)
-      trap 'rm -rf "$tmp_dir"' EXIT
-
-      src=$(nix-build --no-link . -A "$pname.src")
-
-      cp -r "$src/packages/$pname/." "$tmp_dir/"
-      chmod -R +w "$tmp_dir"
-      cd "$tmp_dir"
-
-      # Remove pubspec overrides as in the nix preBuild
-      rm pubspec_overrides.yaml
-
-      # Generate lockfile because it's not included in the source
-      if ! test -f pubspec.lock; then
-        dart pub get
-      fi
-
-      # Convert to JSON
-      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
-    }
-
-    main
-  '';
-}
diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index f51338da775c..e362c1408911 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -7,12 +7,8 @@
   fetchFromGitHub,
   copyDesktopItems,
   makeDesktopItem,
-  runCommand,
-  yq,
-  finamp,
-  _experimental-update-script-combinators,
+  dartUpdateScript,
   nix-update-script,
-  dart,
 }:
 let
   version = "1.0.3";
@@ -66,37 +62,6 @@ flutter347.buildFlutterApplication {
     })
   ];
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          nativeBuildInputs = [ yq ];
-          inherit (finamp) src;
-        }
-        ''
-          cat $src/pubspec.lock | yq > $out
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "finamp.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     # Finamp depends on `ìsar`, which for Linux is only compiled for x86_64. https://github.com/finamp-app/finamp/issues/766
     broken = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64;
diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 7733ee43da04..a41860c5aecd 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -8,13 +8,10 @@
   makeWrapper,
   mimalloc,
   orc,
-  python3,
-  nix,
+  dartUpdateScript,
   gitUpdater,
-  nix-prefetch-git,
   mpv-unwrapped,
   libplacebo,
-  _experimental-update-script-combinators,
   fletTarget ? "linux",
 }:
 
@@ -64,25 +61,8 @@ flutter338.buildFlutterApplication rec {
     "-Wno-error=nontrivial-memcall"
   ];
 
-  passthru = {
-    updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { rev-prefix = "v"; })
-      {
-        command = [
-          "env"
-          "PATH=${
-            lib.makeBinPath [
-              (python3.withPackages (p: [ p.pyyaml ]))
-              nix-prefetch-git
-              nix
-            ]
-          }"
-          "python3"
-          ./update-lockfiles.py
-        ];
-        supportedFeatures = [ "silent" ];
-      }
-    ];
+  passthru.updateScript = dartUpdateScript {
+    updater = gitUpdater { rev-prefix = "v"; };
   };
 
   meta = {
diff --git a/pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py b/pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py
deleted file mode 100644
index cc35d251bd4e..000000000000
--- a/pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py
+++ /dev/null
@@ -1,42 +0,0 @@
-from argparse import ArgumentParser
-from pathlib import Path
-import json
-import subprocess
-import yaml
-
-THIS_FOLDER = Path(__file__).parent
-FLAKE_DIR = THIS_FOLDER
-while True:
-    assert str(FLAKE_DIR) != '/'
-    if (FLAKE_DIR / "flake.nix").exists():
-        break
-    FLAKE_DIR = FLAKE_DIR.parent
-
-source = Path(subprocess.run(['nix-build', FLAKE_DIR, '-A', 'flet-client-flutter.src', '--no-out-link'], stdout=subprocess.PIPE).stdout.decode('utf-8').strip())
-assert source.is_absolute()
-
-source_pubspec_lock = source / "client" / "pubspec.lock"
-
-output_pubspec = THIS_FOLDER / "pubspec.lock.json"
-output_git_hashes = THIS_FOLDER / "git_hashes.json"
-
-data = yaml.safe_load(source_pubspec_lock.open('r'))
-output_pubspec.write_text(json.dumps(data, indent=2) + "\n")
-
-output_data = {}
-
-def hash_git(package):
-    print(package)
-    resolved_ref = package['resolved-ref']
-    url = package['url']
-    full_output = subprocess.run(['nix-prefetch-git', '--url', url, '--rev', resolved_ref], stdout=subprocess.PIPE).stdout.decode('utf-8')
-    json_output = json.loads(full_output)
-    return json_output['hash']
-
-for name, package in data['packages'].items():
-    if package['source'] != 'git':
-        continue
-    hash = hash_git(package['description'])
-    output_data[name] = hash
-
-output_git_hashes.write_text(json.dumps(output_data, indent=2) + "\n")
diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index 8a75dbe5aaef..60fe4ede8f9d 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -2,10 +2,6 @@
   lib,
   buildDartApplication,
   fetchFromGitHub,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
-  nix-update-script,
 }:
 
 buildDartApplication (finalAttrs: {
@@ -21,27 +17,6 @@ buildDartApplication (finalAttrs: {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "fvm.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-    ];
-  };
-
   meta = {
     description = "Simple CLI to manage Flutter SDK versions";
     homepage = "https://github.com/btwld/fvm";
diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index d15f8dad1d1a..315685a8921b 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -9,6 +9,8 @@
   pkg-config,
   gtk3,
   webkitgtk_4_1,
+  dartUpdateScript,
+  nix-update-script,
 }:
 
 let
@@ -93,7 +95,15 @@ flutter341.buildFlutterApplication {
 
   passthru = {
     inherit libgopeed;
-    updateScript = ./update.sh;
+
+    updateScript = dartUpdateScript {
+      updater = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "libgopeed"
+        ];
+      };
+    };
   };
 
   meta = metaCommon // {
diff --git a/pkgs/by-name/go/gopeed/update.sh b/pkgs/by-name/go/gopeed/update.sh
deleted file mode 100755
index 6150079cce3f..000000000000
--- a/pkgs/by-name/go/gopeed/update.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq yq-go nix bash nix-update
-
-set -eou pipefail
-
-PACKAGE_DIR=$(realpath "$(dirname "$0")")
-
-latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/GopeedLab/gopeed/releases/latest | jq --raw-output .tag_name)
-latestVersion=$(echo "$latestTag" | sed 's/^v//')
-
-currentVersion=$(nix eval --raw --file . gopeed.version)
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-fi
-
-nix-update gopeed.libgopeed
-
-curl --fail --silent https://raw.githubusercontent.com/GopeedLab/gopeed/${latestTag}/ui/flutter/pubspec.lock | yq eval --output-format=json --prettyPrint >$PACKAGE_DIR/pubspec.lock.json
-
-$(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
-
diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
index 3f4b44566fc6..f8bc4393790c 100644
--- a/pkgs/by-name/in/interstellar/package.nix
+++ b/pkgs/by-name/in/interstellar/package.nix
@@ -7,11 +7,6 @@
   alsa-lib,
   libass,
   mpv-unwrapped,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
-  nix-update-script,
-  dart,
 }:
 
 flutter350.buildFlutterApplication (finalAttrs: {
@@ -75,37 +70,6 @@ flutter350.buildFlutterApplication (finalAttrs: {
     "${placeholder "out"}/app/${finalAttrs.pname}/lib"
   ];
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "interstellar.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     description = "App for Mbin/Lemmy/PieFed, connecting you to the fediverse";
     homepage = "https://interstellar.jwr.one";
diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index 5c2ebe438d13..4efd6edee914 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -175,8 +175,6 @@ flutter347.buildFlutterApplication {
     })
   ];
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     mainProgram = "intiface_central";
     description = "Intiface Central (Buttplug Frontend) Application for Desktop";
diff --git a/pkgs/by-name/in/intiface-central/update.sh b/pkgs/by-name/in/intiface-central/update.sh
deleted file mode 100755
index f946ff71786a..000000000000
--- a/pkgs/by-name/in/intiface-central/update.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq yq-go nix bash nix-update
-
-set -eou pipefail
-
-PACKAGE_DIR=$(realpath "$(dirname "$0")")
-
-latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/intiface/intiface-central/releases/latest | jq --raw-output .tag_name)
-latestVersion=$(echo "$latestTag" | sed 's/^v//')
-
-currentVersion=$(nix eval --raw --file . intiface-central.version)
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-fi
-
-nix-update intiface-central --version $latestVersion
-
-curl --fail --silent https://raw.githubusercontent.com/intiface/intiface-central/${latestTag}/pubspec.lock | yq eval --output-format=json --prettyPrint >$PACKAGE_DIR/pubspec.lock.json
diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
index 7bd288dec7b1..e527d5a95032 100644
--- a/pkgs/by-name/ja/jaspr_cli/package.nix
+++ b/pkgs/by-name/ja/jaspr_cli/package.nix
@@ -3,9 +3,10 @@
   buildDartApplication,
   fetchFromGitHub,
   versionCheckHook,
-  callPackage,
   yq-go,
   testers,
+  dartUpdateScript,
+  nix-update-script,
 }:
 # Note: Removed jaspr_cli from arguments because we use finalAttrs.finalPackage for tests
 buildDartApplication (finalAttrs: {
@@ -44,7 +45,14 @@ buildDartApplication (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = lib.getExe (callPackage ./update.nix { });
+    updateScript = dartUpdateScript {
+      updater = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          ''${finalAttrs.pname}-v([0-9.]+(:?\+[0-9]+)?)''
+        ];
+      };
+    };
 
     tests = {
       # Basic execution test
diff --git a/pkgs/by-name/ja/jaspr_cli/update.nix b/pkgs/by-name/ja/jaspr_cli/update.nix
deleted file mode 100644
index 8ad4ead0a7ae..000000000000
--- a/pkgs/by-name/ja/jaspr_cli/update.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  writeShellApplication,
-  common-updater-scripts,
-  nix-update,
-  yq-go,
-  dart,
-  nix,
-}:
-let
-  name = "update-jaspr_cli";
-  packageName = "jaspr_cli";
-  packageDir = toString ./.;
-in
-writeShellApplication {
-  inherit name;
-  runtimeInputs = [
-    common-updater-scripts
-    nix-update
-    yq-go
-    dart
-    nix
-  ];
-  text = ''
-    pname="''${UPDATE_NIX_PNAME:-${packageName}}"
-
-    main() {
-      old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
-      new_version=$(get_version)
-      if [[ "$new_version" == "$old_version" ]]; then
-        exit 0
-      fi
-      generate_lockfile
-    }
-
-    get_version() {
-      nix-instantiate --raw --eval --strict -A "$pname.version"
-    }
-
-    generate_lockfile() {
-      tmp_dir=$(mktemp -d)
-      trap 'rm -rf "$tmp_dir"' EXIT
-
-      src=$(nix-build --no-link . -A "$pname.src")
-
-      cp -r "$src/packages/$pname/." "$tmp_dir/"
-      chmod -R +w "$tmp_dir"
-      cd "$tmp_dir"
-
-      # Remove resolution as in the nix build
-      yq -i 'del(.resolution)' pubspec.yaml
-
-      # Generate lockfile because it's not included in the source
-      if ! test -f pubspec.lock; then
-        dart pub get
-      fi
-
-      # Convert to JSON
-      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
-    }
-
-    main
-  '';
-}
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 88dffeaf6680..32f041a07da3 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -13,11 +13,10 @@
   mpv-unwrapped,
   webkitgtk_4_1,
   _experimental-update-script-combinators,
-  nix-update-script,
+  dartUpdateScript,
   runCommand,
   writeShellApplication,
   yq-go,
-  dart,
   jq,
   curl,
   coreutils,
@@ -119,23 +118,8 @@ flutter347.buildFlutterApplication {
         '';
 
     updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "kazumi.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
+      (dartUpdateScript { })
+
       {
         command = [
           (lib.getExe (writeShellApplication {
diff --git a/pkgs/by-name/ke/kelivo/package.nix b/pkgs/by-name/ke/kelivo/package.nix
index c30cc75bbec4..50571f9e03c7 100644
--- a/pkgs/by-name/ke/kelivo/package.nix
+++ b/pkgs/by-name/ke/kelivo/package.nix
@@ -63,8 +63,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     description = "Flutter LLM Chat Client";
     homepage = "https://kelivo.psycheas.top/";
diff --git a/pkgs/by-name/ke/kelivo/update.sh b/pkgs/by-name/ke/kelivo/update.sh
deleted file mode 100755
index e54cb91a3fbd..000000000000
--- a/pkgs/by-name/ke/kelivo/update.sh
+++ /dev/null
@@ -1,29 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash --keep GITHUB_TOKEN -p curl jq nix yq-go flutter nix-update
-
-set -euo pipefail
-
-PACKAGE_DIR=$(realpath "$(dirname "$0")")
-
-latestVersion=$(
-  curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/Chevey339/kelivo/releases/latest |
-    jq -r .tag_name |
-    sed 's/^v//'
-)
-currentVersion=$(nix eval --raw --file . kelivo.version)
-
-[[ $currentVersion == $latestVersion ]] && {
-  echo "package is up-to-date: $currentVersion"
-  exit 0
-}
-
-nix-update --version=$latestVersion kelivo
-
-src=$(nix build --no-link --print-out-paths .#kelivo.src)
-source=$(mktemp -d)
-cp -r --no-preserve=mode "$src/"* "$source"
-pushd "$source"
-flutter pub get
-yq pubspec.lock --output-format=json >"$PACKAGE_DIR/pubspec.lock.json"
-popd
-rm -rf "$source"
diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 9a265fe1b87e..69692b357853 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -12,6 +12,8 @@
   writeText,
   zstd,
   pkg-config,
+  dartUpdateScript,
+  nix-update-script,
 }:
 
 let
@@ -172,7 +174,14 @@ flutter347.buildFlutterApplication {
 
   passthru = {
     inherit rustDep;
-    updateScript = ./update.sh;
+    updateScript = dartUpdateScript {
+      updater = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "rustDep"
+        ];
+      };
+    };
   };
 
   meta = metaCommon // {
diff --git a/pkgs/by-name/ma/mangayomi/update.sh b/pkgs/by-name/ma/mangayomi/update.sh
deleted file mode 100755
index 300a2dc1d077..000000000000
--- a/pkgs/by-name/ma/mangayomi/update.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq yq-go nix bash nix-update
-
-set -eou pipefail
-
-PACKAGE_DIR=$(realpath "$(dirname "$0")")
-
-latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/kodjodevf/mangayomi/releases/latest | jq --raw-output .tag_name)
-latestVersion=$(echo "$latestTag" | sed 's/^v//')
-
-currentVersion=$(nix eval --raw --file . mangayomi.version)
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-fi
-
-nix-update --version $latestVersion --subpackage rustDep mangayomi
-
-curl --fail --silent https://raw.githubusercontent.com/kodjodevf/mangayomi/${latestTag}/pubspec.lock | yq eval --output-format=json --prettyPrint >$PACKAGE_DIR/pubspec.lock.json
-
-$(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
index 08f86878bae8..34b91a08678b 100644
--- a/pkgs/by-name/me/melos/package.nix
+++ b/pkgs/by-name/me/melos/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   buildDartApplication,
+  dartUpdateScript,
+  nix-update-script,
 }:
 buildDartApplication (finalAttrs: {
   pname = "melos";
@@ -36,13 +38,12 @@ buildDartApplication (finalAttrs: {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  passthru = {
-    updateScript = {
-      command = [
-        ./update.sh
-        ./.
+  passthru.updateScript = dartUpdateScript {
+    updater = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        ''^${finalAttrs.pname}-v([0-9]+\\.[0-9]+\\.[0-9]+)$''
       ];
-      supportedFeatures = [ "commit" ];
     };
   };
 
diff --git a/pkgs/by-name/me/melos/update.sh b/pkgs/by-name/me/melos/update.sh
deleted file mode 100755
index b624d730ace3..000000000000
--- a/pkgs/by-name/me/melos/update.sh
+++ /dev/null
@@ -1,91 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq dart yq-go nix
-
-set -e
-
-# Get the directory where this script is located
-script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
-
-# Fetch the latest tags from GitHub
-echo "Fetching latest tags from GitHub..." >&2
-tags=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/invertase/melos/tags?per_page=20")
-
-if [ -z "$tags" ]; then
-  echo "Error: Failed to fetch tags from GitHub" >&2
-  exit 1
-fi
-
-# Extract the latest stable version tag (skip dev versions)
-latest_release=$(echo "$tags" | jq -r '.[] | select(.name | test("^melos-v[0-9]+\\.[0-9]+\\.[0-9]+$")) | .name' | head -1)
-
-if [ -z "$latest_release" ]; then
-  echo "Error: Could not find any stable release tags" >&2
-  exit 1
-fi
-
-new_version=${latest_release#melos-v}
-
-# Get current version from package.nix
-current_version=$(grep 'version = ' "$script_dir/package.nix" | head -1 | sed 's/.*version = "\(.*\)".*/\1/')
-
-echo "Current version: $current_version" >&2
-echo "Latest version: $new_version" >&2
-
-if [ "$new_version" = "$current_version" ]; then
-  echo "Already at latest version" >&2
-  exit 0
-fi
-
-# Create a temporary directory
-tmpdir=$(mktemp -d)
-trap "rm -rf $tmpdir" EXIT
-
-echo "Downloading melos ${latest_release} from GitHub..." >&2
-archive_url="https://github.com/invertase/melos/archive/refs/tags/${latest_release}.tar.gz"
-archive_path="$tmpdir/melos.tar.gz"
-
-if ! curl -sL -o "$archive_path" "$archive_url"; then
-  echo "Error: Failed to download archive" >&2
-  exit 1
-fi
-
-echo "Extracting archive..." >&2
-tar -xzf "$archive_path" -C "$tmpdir"
-
-extracted_dir=$(tar -tzf "$archive_path" | head -1 | cut -d/ -f1)
-source_dir="$tmpdir/$extracted_dir"
-
-# Compute the hash from the downloaded and unpacked archive
-echo "Computing source hash..." >&2
-new_hash=$(nix-hash --type sha256 --sri "$source_dir")
-if [ -z "$new_hash" ]; then
-  echo "Error: Failed to compute source hash" >&2
-  exit 1
-fi
-
-echo "Generating pubspec.lock..." >&2
-cd "$source_dir"
-dart pub get > /dev/null 2>&1
-
-echo "Converting to JSON..." >&2
-yq eval --output-format=json --prettyPrint pubspec.lock > "$tmpdir/pubspec.lock.json"
-
-cp "$tmpdir/pubspec.lock.json" "$script_dir/pubspec.lock.json"
-echo "Updated pubspec.lock.json" >&2
-
-# Update version in package.nix
-sed -i "s/version = \"[^\"]*\";/version = \"${new_version}\";/" "$script_dir/package.nix"
-echo "Updated version to ${new_version}" >&2
-
-# Update hash in package.nix
-sed -i "s|hash = \"[^\"]*\";|hash = \"${new_hash}\";|" "$script_dir/package.nix"
-echo "Updated hash" >&2
-
-# Output commit message
-printf '{
-  "attrPath": "melos",
-  "oldVersion": "%s",
-  "newVersion": "%s",
-  "files": ["pubspec.lock.json", "package.nix"],
-  "commitMessage": "melos: %s -> %s"
-}' "$current_version" "$new_version" "$current_version" "$new_version"
diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
index 636bdb98eb2f..a6f345bc9883 100644
--- a/pkgs/by-name/mh/mhabit/package.nix
+++ b/pkgs/by-name/mh/mhabit/package.nix
@@ -2,11 +2,6 @@
   lib,
   fetchFromGitHub,
   flutter341,
-  _experimental-update-script-combinators,
-  nix-update-script,
-  runCommand,
-  yq-go,
-  dart,
 }:
 
 let
@@ -35,37 +30,6 @@ flutter341.buildFlutterApplication {
     install -Dm644 assets/logo/icon.svg $out/share/icons/hicolor/scalable/io.github.friesi23.mhabit
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "mhabit.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     description = "Track micro habits with easy-to-use charts and tools";
     longDescription = ''
diff --git a/pkgs/by-name/mo/mono_repo/package.nix b/pkgs/by-name/mo/mono_repo/package.nix
index d0cbfc2d1701..dadcce64d32d 100644
--- a/pkgs/by-name/mo/mono_repo/package.nix
+++ b/pkgs/by-name/mo/mono_repo/package.nix
@@ -3,7 +3,8 @@
   buildDartApplication,
   fetchFromGitHub,
   versionCheckHook,
-  callPackage,
+  dartUpdateScript,
+  nix-update-script,
 }:
 buildDartApplication (finalAttrs: {
   pname = "mono_repo";
@@ -31,7 +32,14 @@ buildDartApplication (finalAttrs: {
 
   doInstallCheck = true;
 
-  passthru.updateScript = lib.getExe (callPackage ./update.nix { });
+  passthru.updateScript = dartUpdateScript {
+    updater = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        ''${finalAttrs.pname}-v([0-9.]+(:?\\+[0-9]+)?)''
+      ];
+    };
+  };
 
   meta = {
     mainProgram = "mono_repo";
diff --git a/pkgs/by-name/mo/mono_repo/update.nix b/pkgs/by-name/mo/mono_repo/update.nix
deleted file mode 100644
index ff669289e84d..000000000000
--- a/pkgs/by-name/mo/mono_repo/update.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  writeShellApplication,
-  common-updater-scripts,
-  nix-update,
-  yq-go,
-  dart,
-  nix,
-}:
-let
-  name = "update-mono_repo";
-  packageName = "mono_repo";
-  packageDir = toString ./.;
-in
-writeShellApplication {
-  inherit name;
-  runtimeInputs = [
-    common-updater-scripts
-    nix-update
-    yq-go
-    dart
-    nix
-  ];
-  text = ''
-    pname="''${UPDATE_NIX_PNAME:-${packageName}}"
-
-    main() {
-      old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
-      new_version=$(get_version)
-      if [[ "$new_version" == "$old_version" ]]; then
-        exit 0
-      fi
-      generate_lockfile
-    }
-
-    get_version() {
-      nix-instantiate --raw --eval --strict -A "$pname.version"
-    }
-
-    generate_lockfile() {
-      tmp_dir=$(mktemp -d)
-      trap 'rm -rf "$tmp_dir"' EXIT
-
-      src=$(nix-build --no-link . -A "$pname.src")
-
-      cp -r "$src/$pname/." "$tmp_dir/"
-      chmod -R +w "$tmp_dir"
-      cd "$tmp_dir"
-
-      # Generate lockfile because it's not included in the source
-      if ! test -f pubspec.lock; then
-        dart pub get
-      fi
-
-      # Convert to JSON
-      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
-    }
-
-    main
-  '';
-}
diff --git a/pkgs/by-name/mu/musicpod/package.nix b/pkgs/by-name/mu/musicpod/package.nix
index 1ce057a2f993..befd4687980d 100644
--- a/pkgs/by-name/mu/musicpod/package.nix
+++ b/pkgs/by-name/mu/musicpod/package.nix
@@ -8,11 +8,6 @@
   libass,
   libnotify,
   pulseaudio,
-  runCommand,
-  _experimental-update-script-combinators,
-  yq-go,
-  nix-update-script,
-  dart,
 }:
 
 flutter341.buildFlutterApplication (finalAttrs: {
@@ -77,37 +72,6 @@ flutter341.buildFlutterApplication (finalAttrs: {
     install -Dm644 snap/gui/musicpod.png -t $out/share/icons/hicolor/256x256/apps
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          nativeBuildInputs = [ yq-go ];
-          inherit (finalAttrs) src;
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "musicpod.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     description = "Music, radio, television and podcast player";
     homepage = "https://github.com/ubuntu-flutter-community/musicpod";
diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index 80d8313e9aec..1a82b1f02a43 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -13,11 +13,6 @@
   libpulseaudio,
   mpv-unwrapped,
   imagemagick,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
-  nix-update-script,
-  dart,
 }:
 
 let
@@ -129,37 +124,6 @@ flutter347.buildFlutterApplication {
     install -D --mode=0644 oneAnime.desktop --target-directory $out/share/applications
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "oneanime.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     description = "Anime1 third-party client with bullet screen";
     homepage = "https://github.com/Predidit/oneAnime";
diff --git a/pkgs/by-name/pa/pana/package.nix b/pkgs/by-name/pa/pana/package.nix
index 55bff12a2d6b..df7e4be8dc21 100644
--- a/pkgs/by-name/pa/pana/package.nix
+++ b/pkgs/by-name/pa/pana/package.nix
@@ -48,7 +48,6 @@ buildDartApplication rec {
   '';
 
   passthru = {
-    updateScript = lib.getExe (callPackage ./update.nix { });
     tests = callPackage ./tests.nix { };
   };
 
diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
deleted file mode 100644
index a13c51368257..000000000000
--- a/pkgs/by-name/pa/pana/update.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  writeShellApplication,
-  common-updater-scripts,
-  nix-update,
-  yq-go,
-  dart,
-  nix,
-}:
-let
-  name = "update-pana";
-  packageName = "pana";
-  packageDir = toString ./.;
-in
-writeShellApplication {
-  inherit name;
-  runtimeInputs = [
-    common-updater-scripts
-    nix-update
-    yq-go
-    dart
-    nix
-  ];
-  text = ''
-    pname="''${UPDATE_NIX_PNAME:-${packageName}}"
-
-    main() {
-      old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable
-      new_version=$(get_version)
-      if [[ "$new_version" == "$old_version" ]]; then
-        exit 0
-      fi
-      generate_lockfile
-    }
-
-    get_version() {
-      nix-instantiate --raw --eval --strict -A "$pname.version"
-    }
-
-    generate_lockfile() {
-      tmp_dir=$(mktemp -d)
-      trap 'rm -rf "$tmp_dir"' EXIT
-
-      src=$(nix-build --no-link . -A "$pname.src")
-
-      cp -r "$src/." "$tmp_dir/"
-      chmod -R +w "$tmp_dir"
-      cd "$tmp_dir"
-
-      # Generate lockfile because it's not included in the source
-      if ! test -f pubspec.lock; then
-        dart pub get
-      fi
-
-      # Convert to JSON
-      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
-    }
-
-    main
-  '';
-}
diff --git a/pkgs/by-name/pr/protoc-gen-dart/package.nix b/pkgs/by-name/pr/protoc-gen-dart/package.nix
index 4f49c6d1aec0..3267f6a964f2 100644
--- a/pkgs/by-name/pr/protoc-gen-dart/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-dart/package.nix
@@ -2,11 +2,8 @@
   lib,
   buildDartApplication,
   fetchFromGitHub,
-  _experimental-update-script-combinators,
+  dartUpdateScript,
   gitUpdater,
-  writeShellScript,
-  dart,
-  yq-go,
 }:
 
 buildDartApplication rec {
@@ -30,20 +27,9 @@ buildDartApplication rec {
     popd
   '';
 
-  passthru.updateScript = _experimental-update-script-combinators.sequence [
-    (gitUpdater { rev-prefix = "protoc_plugin-v"; } // { supportedFeatures = [ ]; })
-    (writeShellScript "update-protoc-gen-dart" ''
-      src=$(nix build --print-out-paths --no-link .#protoc-gen-dart.src)
-      export HOME=$(mktemp -d)
-      WORKDIR=$(mktemp -d)
-      cp --recursive --no-preserve=mode $src/* $WORKDIR
-      PACKAGE_DIR=$(dirname $(EDITOR=echo nix edit --file . protoc-gen-dart))
-      pushd $WORKDIR
-      ${lib.getExe dart} pub update
-      ${lib.getExe yq-go} eval --output-format=json --prettyPrint pubspec.lock > $PACKAGE_DIR/pubspec.lock.json
-      popd
-    '')
-  ];
+  passthru.updateScript = dartUpdateScript {
+    updater = gitUpdater { rev-prefix = "protoc_plugin-v"; };
+  };
 
   meta = {
     description = "Protobuf plugin for generating Dart code";
diff --git a/pkgs/by-name/pr/proxypin/package.nix b/pkgs/by-name/pr/proxypin/package.nix
index 01c677e11f73..bcaeaf87349e 100644
--- a/pkgs/by-name/pr/proxypin/package.nix
+++ b/pkgs/by-name/pr/proxypin/package.nix
@@ -3,9 +3,8 @@
   flutter338,
   fetchFromGitHub,
   autoPatchelfHook,
-  writeShellScript,
-  nix-update,
-  yq-go,
+  dartUpdateScript,
+  nix-update-script,
 }:
 
 let
@@ -41,19 +40,13 @@ flutter338.buildFlutterApplication {
     install -D --mode=0644 assets/icon.png $out/share/icons/hicolor/256x256/apps/proxypin.png
   '';
 
-  passthru.updateScript = writeShellScript "update-proxypin" ''
-    ${lib.getExe nix-update} --use-github-releases proxypin
-    export HOME=$(mktemp -d)
-    src=$(nix build --no-link --print-out-paths .#proxypin.src)
-    WORKDIR=$(mktemp -d)
-    cp --recursive --no-preserve=mode $src/* $WORKDIR
-    PACKAGE_DIR=$(dirname $(EDITOR=echo nix edit --file . proxypin))
-    pushd $WORKDIR
-    ${lib.getExe flutter338} pub get
-    ${lib.getExe yq-go} eval --output-format=json --prettyPrint pubspec.lock > $PACKAGE_DIR/pubspec.lock.json
-    popd
-    $(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
-  '';
+  passthru.updateScript = dartUpdateScript {
+    updater = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+      ];
+    };
+  };
 
   meta = {
     description = "Capture HTTP(S) traffic software";
diff --git a/pkgs/by-name/re/recon/package.nix b/pkgs/by-name/re/recon/package.nix
index 093f78163816..8c5fad6448cf 100644
--- a/pkgs/by-name/re/recon/package.nix
+++ b/pkgs/by-name/re/recon/package.nix
@@ -3,7 +3,6 @@
   flutter347,
   fetchFromGitHub,
   copyDesktopItems,
-  nix-update-script,
   makeDesktopItem,
 }:
 
@@ -24,8 +23,6 @@ flutter347.buildFlutterApplication (finalAttrs: {
 
   patches = [ ./disable-updates.patch ];
 
-  passthru.updateScript = nix-update-script { };
-
   postInstall = ''
     install -Dm644 assets/images/logo512.png "$out/share/icons/hicolor/512x512/apps/recon.png"
   '';
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index d68075ddf549..49240c3e64d2 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -20,7 +20,6 @@
   libyuv,
   pam,
   makeDesktopItem,
-  nix-update-script,
   rustPlatform,
   libayatana-appindicator,
   rustc,
@@ -267,8 +266,6 @@ flutter329.buildFlutterApplication (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
     homepage = "https://rustdesk.com";
diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
index 975a24e829fe..4644ad78d32b 100644
--- a/pkgs/by-name/sa/saber/package.nix
+++ b/pkgs/by-name/sa/saber/package.nix
@@ -11,10 +11,6 @@
   jdk,
   zlib,
   runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
-  nix-update-script,
-  dart,
 }:
 
 let
@@ -74,37 +70,6 @@ flutter344.buildFlutterApplication {
     patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/saber/lib/lib*.so
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "saber.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     description = "Cross-platform open-source app built for handwriting";
     homepage = "https://github.com/saber-notes/saber";
diff --git a/pkgs/by-name/se/server-box/package.nix b/pkgs/by-name/se/server-box/package.nix
index a3014040e919..03f631f4f9a9 100644
--- a/pkgs/by-name/se/server-box/package.nix
+++ b/pkgs/by-name/se/server-box/package.nix
@@ -5,11 +5,6 @@
   autoPatchelfHook,
   copyDesktopItems,
   makeDesktopItem,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
-  nix-update-script,
-  dart,
 }:
 
 let
@@ -60,37 +55,6 @@ flutter344.buildFlutterApplication {
     install -D --mode=0644 assets/app_icon.png $out/share/icons/hicolor/512x512/apps/server-box.png
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "server-box.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
-    ];
-  };
-
   meta = {
     description = "Server status & toolbox";
     homepage = "https://serverbox.lpkt.cn";
diff --git a/pkgs/by-name/se/serverpod_cli/package.nix b/pkgs/by-name/se/serverpod_cli/package.nix
index d87a281dfba6..0bfb7ab0aca1 100644
--- a/pkgs/by-name/se/serverpod_cli/package.nix
+++ b/pkgs/by-name/se/serverpod_cli/package.nix
@@ -48,8 +48,6 @@ buildDartApplication rec {
 
   versionCheckKeepEnvironment = "HOME";
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     mainProgram = "serverpod";
     homepage = "https://serverpod.dev";
diff --git a/pkgs/by-name/se/serverpod_cli/update.sh b/pkgs/by-name/se/serverpod_cli/update.sh
deleted file mode 100755
index 44d18ed69ede..000000000000
--- a/pkgs/by-name/se/serverpod_cli/update.sh
+++ /dev/null
@@ -1,56 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils jq yq-go git nix-prefetch-github common-updater-scripts dart
-
-set -euo pipefail
-
-PACKAGE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
-NIX_FILE="$PACKAGE_DIR/package.nix"
-
-echo "Checking for latest serverpod version..."
-latest_version=$(git ls-remote --tags https://github.com/serverpod/serverpod.git | \
-    grep -v "\^{}" | \
-    cut -f2 | \
-    sed 's/refs\/tags\///' | \
-    grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | \
-    sort -V | \
-    tail -n 1)
-
-current_version=$(sed -n 's/^[[:space:]]*version = "\(.*\)";/\1/p' "$NIX_FILE")
-
-if [[ "$latest_version" == "$current_version" ]]; then
-    echo "serverpod_cli is already up to date ($current_version)"
-    exit 0
-fi
-
-echo "Updating serverpod_cli from $current_version to $latest_version"
-
-echo "Prefetching source for $latest_version..."
-PREFETCH_OUT=$(nix-prefetch-github serverpod serverpod --rev "$latest_version")
-echo "Prefetch output: $PREFETCH_OUT"
-new_hash=$(echo "$PREFETCH_OUT" | jq -r .hash)
-echo "New hash: $new_hash"
-
-update-source-version serverpod_cli "$latest_version" "$new_hash" --version-key=version --file="$NIX_FILE"
-
-echo "Generating fresh pubspec.lock.json..."
-TMPDIR=$(mktemp -d)
-trap 'rm -rf "$TMPDIR"' EXIT
-
-src=$(nix-build --no-link . -A serverpod_cli.src)
-
-cp -r "$src/tools/serverpod_cli/"* "$TMPDIR/"
-chmod -R +w "$TMPDIR"
-cd "$TMPDIR"
-
-# Remove dependency_overrides as in the nix build
-yq -i 'del(.dependency_overrides)' pubspec.yaml
-
-# Generate lockfile because it's not included in the source
-if ! test -f pubspec.lock; then
-  dart pub get
-fi
-
-# Convert to JSON
-yq -o=json . pubspec.lock > "$PACKAGE_DIR/pubspec.lock.json"
-
-echo "Update complete: $current_version -> $latest_version"
diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
index b57b8d21f0b0..07174b55d519 100644
--- a/pkgs/by-name/si/sideswap/package.nix
+++ b/pkgs/by-name/si/sideswap/package.nix
@@ -8,11 +8,8 @@
 
   # Needed for update script.
   _experimental-update-script-combinators,
+  dartUpdateScript,
   gitUpdater,
-  runCommand,
-  sideswap,
-  yq-go,
-  dart,
 }:
 
 let
@@ -74,43 +71,12 @@ flutter347.buildFlutterApplication (finalAttrs: {
     # Expose lib to access it via sideswap.lib from the update script.
     lib = libsideswap-client;
 
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-
     # Usage: nix-shell maintainers/scripts/update.nix --argstr package sideswap
     updateScript = _experimental-update-script-combinators.sequence [
       # Update sideswap to new release.
-      (
-        (gitUpdater { rev-prefix = "v"; })
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-
-      # Update pubspec.lock.json file and related gitHashes attribute.
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "sideswap.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-      {
-        command = [
-          dart.fetchGitHashesScript
-          "--input"
-          ./pubspec.lock.json
-          "--output"
-          ./git-hashes.json
-        ];
-        supportedFeatures = [ ];
-      }
+      (dartUpdateScript {
+        updater = gitUpdater { rev-prefix = "v"; };
+      })
 
       # Update libsideswap-client sub-package.
       {
diff --git a/pkgs/by-name/si/simple-live-app/package.nix b/pkgs/by-name/si/simple-live-app/package.nix
index 9957b42f0d1b..f325e65eb088 100644
--- a/pkgs/by-name/si/simple-live-app/package.nix
+++ b/pkgs/by-name/si/simple-live-app/package.nix
@@ -54,8 +54,6 @@ flutter332.buildFlutterApplication (finalAttrs: {
     "${placeholder "out"}/app/simple-live-app/lib"
   ];
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     description = "Simply Watch Live";
     homepage = "https://github.com/xiaoyaocz/dart_simple_live";
diff --git a/pkgs/by-name/si/simple-live-app/update.sh b/pkgs/by-name/si/simple-live-app/update.sh
deleted file mode 100755
index 8a22cb2fc38d..000000000000
--- a/pkgs/by-name/si/simple-live-app/update.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p yq nix bash coreutils nix-update common-updater-scripts ripgrep flutter
-
-set -eou pipefail
-
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR"/..
-while ! test -f flake.nix; do cd ..; done
-NIXPKGS_DIR="$PWD"
-
-latestVersion=$(
-    list-git-tags --url=https://github.com/xiaoyaocz/dart_simple_live |
-        rg '^v(.*)' -r '$1' |
-        sort --version-sort |
-        tail -n1
-)
-
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; simple-live-app.version or (lib.getVersion simple-live-app)" | tr -d '"')
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-fi
-
-nix-update --version=$latestVersion simple-live-app
-
-export HOME="$(mktemp -d)"
-src="$(nix-build --no-link "$NIXPKGS_DIR" -A simple-live-app.src)"
-TMPDIR="$(mktemp -d)"
-cp --recursive --no-preserve=mode "$src"/* $TMPDIR
-cd "$TMPDIR"/simple_live_app
-flutter pub get
-yq . pubspec.lock >"$PACKAGE_DIR"/pubspec.lock.json
-rm -rf $TMPDIR
diff --git a/pkgs/by-name/sl/sly/package.nix b/pkgs/by-name/sl/sly/package.nix
index c0aba268bf29..d2e4cb7d0144 100644
--- a/pkgs/by-name/sl/sly/package.nix
+++ b/pkgs/by-name/sl/sly/package.nix
@@ -2,10 +2,6 @@
   lib,
   fetchFromCodeberg,
   flutter347,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
-  nix-update-script,
 }:
 
 flutter347.buildFlutterApplication (finalAttrs: {
@@ -27,27 +23,6 @@ flutter347.buildFlutterApplication (finalAttrs: {
     install -Dm0644 linux/flatpak/page.kramo.Sly-symbolic.svg $out/share/icons/hicolor/symbolic/apps/page.kramo.Sly-symbolic.svg
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "sly.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-    ];
-  };
-
   meta = {
     description = "Friendly image editor";
     homepage = "https://codeberg.org/Sly/Sly";
diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
index 138b92701ae6..f27883712bea 100644
--- a/pkgs/by-name/tt/tts-mod-vault/package.nix
+++ b/pkgs/by-name/tt/tts-mod-vault/package.nix
@@ -4,10 +4,6 @@
   makeDesktopItem,
   copyDesktopItems,
   fetchFromGitHub,
-  runCommand,
-  yq-go,
-  nix-update-script,
-  _experimental-update-script-combinators,
 }:
 
 flutter344.buildFlutterApplication (finalAttrs: {
@@ -45,27 +41,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
     install -m 444 -D assets/icon/tts_mod_vault_icon.png $out/share/icons/tts_mod_vault.png
   '';
 
-  passthru = {
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "tts-mod-vault.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-    ];
-  };
-
   meta = {
     description = "Download and backup assets for your Tabletop Simulator mods";
     homepage = "https://github.com/markomijic/TTS-Mod-Vault";
diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index 48d16a4af9eb..97e63316fe12 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -2,6 +2,8 @@
   buildDartApplication,
   fetchFromGitHub,
   lib,
+  dartUpdateScript,
+  nix-update-script,
 }:
 
 buildDartApplication (finalAttrs: {
@@ -26,7 +28,11 @@ buildDartApplication (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = dartUpdateScript {
+    updater = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+  };
 
   meta = {
     changelog = "https://github.com/filiph/unsure/blob/${finalAttrs.src.rev}/CHANGELOG.md";
diff --git a/pkgs/by-name/un/unsure/update.sh b/pkgs/by-name/un/unsure/update.sh
deleted file mode 100755
index bab31e068adf..000000000000
--- a/pkgs/by-name/un/unsure/update.sh
+++ /dev/null
@@ -1,26 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts dart jq nix-update yq
-
-set -o errexit -o nounset -o pipefail
-
-# TODO: Expand to get new version automatically once implemented upstream
-
-package_dir="$(dirname "${BASH_SOURCE[0]}")"
-
-# Create new pubspec.lock.json
-cleanup() {
-    rm --force --recursive "${tmpdir}"
-}
-trap cleanup EXIT
-tmpdir="$(mktemp -d)"
-
-src="$(nix-build --no-link --attr unsure.src)"
-cp "${src}"/pubspec.* "${tmpdir}"
-
-if ! [[ -f pubspec.lock ]]; then
-    dart pub --directory="${tmpdir}" update
-fi
-
-yq . "${tmpdir}/pubspec.lock" >"${package_dir}/pubspec.lock.json"
-
-nix-update --version=branch unsure
diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index 3ba0571f35a5..5928c093331b 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -42,8 +42,6 @@ buildDartApplication {
       $out/share/krunner/dbusplugins/plasma-runner-vscode_runner.desktop
   '';
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     description = "KRunner plugin for quickly opening recent VSCode workspaces";
     homepage = "https://github.com/Merrit/vscode-runner";
diff --git a/pkgs/by-name/vs/vscode-runner/update.sh b/pkgs/by-name/vs/vscode-runner/update.sh
deleted file mode 100755
index faef7c5b66e6..000000000000
--- a/pkgs/by-name/vs/vscode-runner/update.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p yq jq common-updater-scripts dart
-
-set -xeu -o pipefail
-
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR/.."
-while ! test -f flake.nix; do cd ..; done
-NIXPKGS_DIR="$PWD"
-
-# Get latest version number from GitHub
-version="$(
-  curl --silent https://api.github.com/repos/Merrit/vscode-runner/releases/latest |
-    jq '.tag_name | ltrimstr("v")' --raw-output
-)"
-
-# Update to latest version
-cd "$NIXPKGS_DIR"
-update-source-version vscode-runner "$version"
-
-# Create new pubspec.lock.json
-TMPDIR="$(mktemp -d)"
-cd "$TMPDIR"
-
-src=$(nix-build --no-link "$NIXPKGS_DIR" -A vscode-runner.src)
-cp $src/pubspec.* .
-
-if ! test -f pubspec.lock; then
-  dart pub update
-fi
-
-yq . pubspec.lock > "$PACKAGE_DIR/pubspec.lock.json"
-
-rm -rf "$TMPDIR"
diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
index f751551a5642..cd07714db6d2 100644
--- a/pkgs/by-name/we/webdev/package.nix
+++ b/pkgs/by-name/we/webdev/package.nix
@@ -3,9 +3,10 @@
   buildDartApplication,
   fetchFromGitHub,
   versionCheckHook,
-  callPackage,
   testers,
   yq-go,
+  dartUpdateScript,
+  nix-update-script,
 }:
 buildDartApplication (finalAttrs: {
   pname = "webdev";
@@ -42,7 +43,14 @@ buildDartApplication (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = lib.getExe (callPackage ./update.nix { });
+    updateScript = dartUpdateScript {
+      updater = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "${finalAttrs.pname}-v([0-9.]+(:?\\\\+[0-9]+)?)"
+        ];
+      };
+    };
 
     tests = {
       # Basic usage check
diff --git a/pkgs/by-name/we/webdev/update.nix b/pkgs/by-name/we/webdev/update.nix
deleted file mode 100644
index c1a8824a46f5..000000000000
--- a/pkgs/by-name/we/webdev/update.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  writeShellApplication,
-  common-updater-scripts,
-  nix-update,
-  yq-go,
-  dart,
-  nix,
-}:
-let
-  name = "update-webdev";
-  packageName = "webdev";
-  packageDir = toString ./.;
-in
-writeShellApplication {
-  inherit name;
-  runtimeInputs = [
-    common-updater-scripts
-    nix-update
-    yq-go
-    dart
-    nix
-  ];
-  text = ''
-    pname="''${UPDATE_NIX_PNAME:-${packageName}}"
-
-    main() {
-      old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
-      new_version=$(get_version)
-      if [[ "$new_version" == "$old_version" ]]; then
-        exit 0
-      fi
-      generate_lockfile
-    }
-
-    get_version() {
-      nix-instantiate --raw --eval --strict -A "$pname.version"
-    }
-
-    generate_lockfile() {
-      tmp_dir=$(mktemp -d)
-      trap 'rm -rf "$tmp_dir"' EXIT
-
-      src=$(nix-build --no-link . -A "$pname.src")
-
-      cp -r "$src/$pname/." "$tmp_dir/"
-      chmod -R +w "$tmp_dir"
-      cd "$tmp_dir"
-
-      # Remove dev_dependencies as in the nix build
-      yq -i 'del(.dev_dependencies)' pubspec.yaml
-
-      # Generate lockfile because it's not included in the source
-      if ! test -f pubspec.lock; then
-        dart pub get
-      fi
-
-      # Convert to JSON
-      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
-    }
-
-    main
-  '';
-}
diff --git a/pkgs/by-name/wi/windsend/package.nix b/pkgs/by-name/wi/windsend/package.nix
index 3c8b34880481..80ca06341262 100644
--- a/pkgs/by-name/wi/windsend/package.nix
+++ b/pkgs/by-name/wi/windsend/package.nix
@@ -67,8 +67,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
     install -Dm644 ../../app_icon/web/icon-512.png $out/share/icons/hicolor/512x512/apps/windsend.png
   '';
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     description = "Quickly and securely sync clipboard, transfer files and directories between devices";
     homepage = "https://github.com/doraemonkeys/WindSend";
diff --git a/pkgs/by-name/wi/windsend/update.sh b/pkgs/by-name/wi/windsend/update.sh
deleted file mode 100755
index 9a6a7ad53862..000000000000
--- a/pkgs/by-name/wi/windsend/update.sh
+++ /dev/null
@@ -1,32 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p yq nix bash coreutils nix-update common-updater-scripts ripgrep flutter
-
-set -euo pipefail
-
-PACKAGE_DIR=$(realpath "$(dirname "$0")")
-
-latestVersion=$(
-    list-git-tags --url=https://github.com/doraemonkeys/WindSend |
-        rg '^v(.*)' -r '$1' |
-        sort --version-sort |
-        tail -n1
-)
-
-currentVersion=$(nix eval --raw --file . windsend.version)
-
-[[ $currentVersion == $latestVersion ]] && {
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-}
-
-nix-update --version=$latestVersion windsend
-
-src=$(nix build --no-link --print-out-paths .#windsend.src)
-source=$(mktemp -d)
-cp -r --no-preserve=mode "$src/"* "$source"
-pushd "$source/flutter/wind_send"
-flutter pub get
-yq . pubspec.lock >"$PACKAGE_DIR/pubspec.lock.json"
-popd
-rm -rf "$source"
-$(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index 201e556635d6..3afda0fb054a 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -8,9 +8,7 @@
   libappindicator,
   gnome-screenshot,
   removeReferencesTo,
-  runCommand,
-  yq-go,
-  _experimental-update-script-combinators,
+  dartUpdateScript,
   nix-update-script,
 }:
 
@@ -81,26 +79,11 @@ flutter347.buildFlutterApplication (finalAttrs: {
 
   passthru = {
     helper = python3Packages.callPackage ./helper.nix { inherit (finalAttrs) src version meta; };
-    pubspecSource =
-      runCommand "pubspec.lock.json"
-        {
-          inherit (finalAttrs) src;
-          nativeBuildInputs = [ yq-go ];
-          strictDeps = true;
-          __structuredAttrs = true;
-        }
-        ''
-          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
-        '';
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { extraArgs = [ "--use-github-releases" ]; })
-      (
-        (_experimental-update-script-combinators.copyAttrOutputToFile "yubioath-flutter.pubspecSource" ./pubspec.lock.json)
-        // {
-          supportedFeatures = [ ];
-        }
-      )
-    ];
+    updateScript = dartUpdateScript {
+      updater = nix-update-script {
+        extraArgs = [ "--use-github-releases" ];
+      };
+    };
   };
 
   meta = {
