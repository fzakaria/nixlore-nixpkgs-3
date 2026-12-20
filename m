From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butterfly: 2.6.3 -> 2.6.4
Date: Sun, 20 Dec 2026 07:52:46 +0000
Message-ID: <604968.patch.1552b13cec35@nixpkgs.nixlore.dev>
In-Reply-To: <604968@nixpkgs.nixlore.dev>
References: <604968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604968/commits/1552b13cec35cb4aeb0940f5b800b669a3ad728a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/git-hashes.json     |  16 +-
 pkgs/by-name/bu/butterfly/package.nix         |  55 ++++-
 pkgs/by-name/bu/butterfly/pubspec.lock.json   | 220 +++++++++---------
 .../dart/package-source-builders/default.nix  |   1 -
 .../onenote_parser/default.nix                |  58 -----
 5 files changed, 174 insertions(+), 176 deletions(-)
 delete mode 100644 pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix

diff --git a/pkgs/by-name/bu/butterfly/git-hashes.json b/pkgs/by-name/bu/butterfly/git-hashes.json
index dfbc06b29891..e1e486af8da5 100644
--- a/pkgs/by-name/bu/butterfly/git-hashes.json
+++ b/pkgs/by-name/bu/butterfly/git-hashes.json
@@ -1,18 +1,18 @@
 {
   "barcode": "sha256-jNuJOm3pnnnp+Vx7eqxFh0SpOSDvI8wCD9gbD4856ac=",
-  "dart_leap": "sha256-oO5851cIdrW/asgOePxvwUgjn1XchkH9CKJUruvlLYI=",
-  "keybinder": "sha256-fZJ+wcGHr5n2xpUojeJSIWrx1ZStmHHPdbv/CexUWOI=",
-  "lw_file_system": "sha256-ALl6Pgk/r/0v0DPLiIbVhv6avau+FYvbvS7k9DEsZE0=",
+  "dart_leap": "sha256-VpbxxOz1pTOeBGy8eG1V2npy6m9Fe8QzeBh0Tt26Fzs=",
+  "keybinder": "sha256-2XihlRao5QimViahRDWEIWrQ57ccigiK+0B0KXfRZt4=",
+  "lw_file_system": "sha256-phM9VQlUQZxI0QkzQrMZKlE4Y6UuwfF+xlIDCUI6g24=",
   "lw_file_system_api": "sha256-gEHKMmvFIkfCrhmoF8U537A+qjCfO7lRWnaMliNMsxc=",
-  "lw_sysapi": "sha256-zFEXrbFh9IjP7g3yIFVFBntLE8RzloQKDkyBMAKDVOc=",
-  "material_leap": "sha256-3SA47GU0S059mKXFu8Cy3XapKqhYH8K1EyMTLXLgpR4=",
+  "lw_sysapi": "sha256-DGjM+EWMT7a9G9bPqypf9a39dhf8pRaDhRMi6kIjJQw=",
+  "material_leap": "sha256-IJYgJEARSYu7eDVh+vPQmH34BHt6l4j1vDToyylBQGI=",
   "networker": "sha256-FnDEgsr70tBsYXoTV43Q2QHkL0+vLCvJQ0zfAKBRvSQ=",
   "networker_crypto": "sha256-bEcosHCwmgbBpUpL3wkUsSqi7z/0itAFRk+KCGGeWX8=",
   "networker_socket": "sha256-bEcosHCwmgbBpUpL3wkUsSqi7z/0itAFRk+KCGGeWX8=",
-  "onenote_parser": "sha256-xlW3Nz+Rx7aRyJMwFLyFbOTP4sP5umdxlQPd4dra978=",
+  "onenote_parser": "sha256-aEYe/PaEeOMokfY4AXTba44zhidWAScFf+KHfe55lKk=",
   "phosphor_flutter": "sha256-QFagf2pbvJGRaCmmAoMYsTQcp4bvJjs2MwwCrvrU5z0=",
   "popover": "sha256-yoBGJrd7+5HHvTbbxJ81j9bnT9yJBpgyOO+kl+KABHw=",
-  "settings_leap": "sha256-KjgSLD5N+3g40etoOGFErK5T4JbjllCQ4Ej/QXs27dE=",
+  "settings_leap": "sha256-ULsYr5kWm1QnzcMjBq1uXTUgFo4pMglhUQSGLNtdoZw=",
   "svg_normalizer": "sha256-D+uHNfywLO6+M8XccwXvGVLvk/osBuEXzjuXznnweTM=",
-  "swamp_api": "sha256-vLpp1um5do8j6sppNBgJsmqcIxXsp4zYOrhaarPKQSc="
+  "swamp_api": "sha256-ePNStBtO6CoqNEFFogCmaAKj7jDS6Ua80e+DJjHYAxk="
 }
diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index e963f3fa5aec..5482cd1d70b6 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -1,23 +1,26 @@
 {
   lib,
-  flutter347,
+  flutter350,
   fetchFromGitHub,
   runCommand,
   yq-go,
   _experimental-update-script-combinators,
   gitUpdater,
   dart,
+  rustPlatform,
+  stdenvNoCC,
+  writeText,
 }:
 
-flutter347.buildFlutterApplication (finalAttrs: {
+flutter350.buildFlutterApplication (finalAttrs: {
   pname = "butterfly";
-  version = "2.6.3";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "LinwoodDev";
     repo = "Butterfly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wA2x3WB9XXWDgiuCOBPWawRBsAPdZzJhFVvGXxeibAM=";
+    hash = "sha256-V+XhfwXau1xisC4p6scjdDGmhhB19NNuLYjg1aMCrgI=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
@@ -26,6 +29,50 @@ flutter347.buildFlutterApplication (finalAttrs: {
 
   gitHashes = lib.importJSON ./git-hashes.json;
 
+  customSourceBuilders.onenote_parser =
+    { version, src, ... }:
+    let
+      rustDep = rustPlatform.buildRustPackage {
+        pname = "onenote_parser-rs";
+        inherit version src;
+
+        sourceRoot = "${src.name}/${src.passthru.packageRoot}/rust";
+
+        cargoHash = "sha256-yLkemSehLawUzYz559ZVGfD3P0lKXjWNGT5D46cbKME=";
+      };
+    in
+    stdenvNoCC.mkDerivation {
+      pname = "onenote_parser";
+      inherit version src;
+      inherit (src) passthru;
+
+      setupHook = writeText "onenote_parser-setup-hook" ''
+        onenoteParserFixupHook() {
+          runtimeDependencies+=('${rustDep}')
+        }
+
+        preFixupHooks+=(onenoteParserFixupHook)
+      '';
+
+      postPatch = ''
+        cp ${(writeText "build.dart" ''
+          import 'package:hooks/hooks.dart';
+
+          void main(List<String> args) async {
+            await build(args, (input, output) async {});
+          }
+        '')} ${src.passthru.packageRoot}/hook/build.dart
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        cp -r . $out
+
+        runHook postInstall
+      '';
+    };
+
   postInstall = ''
     cp -r linux/debian/usr/share $out/share
   '';
diff --git a/pkgs/by-name/bu/butterfly/pubspec.lock.json b/pkgs/by-name/bu/butterfly/pubspec.lock.json
index dc94595f4d98..f026333d1ed8 100644
--- a/pkgs/by-name/bu/butterfly/pubspec.lock.json
+++ b/pkgs/by-name/bu/butterfly/pubspec.lock.json
@@ -71,7 +71,7 @@
       "version": "2.7.0"
     },
     "async": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "async",
         "sha256": "e2eb0491ba5ddb6177742d2da23904574082139b07c1e33b8503b9f46f3e1a37",
@@ -95,21 +95,21 @@
       "dependency": "transitive",
       "description": {
         "name": "bloc",
-        "sha256": "e03b235924e4f509c27b5d6b2f949200e0a91149a9818b4f65eeb56662b75413",
+        "sha256": "067436778f1cda2ce859b4fbc640dddf008d3101c35daa7bbdee88725c9e8637",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.2.1"
+      "version": "9.2.3"
     },
     "bloc_concurrency": {
       "dependency": "direct main",
       "description": {
         "name": "bloc_concurrency",
-        "sha256": "86b7b17a0a78f77fca0d7c030632b59b593b22acea2d96972588f40d4ef53a94",
+        "sha256": "70ac974c1a609866c3647fb7910d0546e4a76fb9f3cedea4caf66290387a09de",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.0"
+      "version": "0.3.2"
     },
     "boolean_selector": {
       "dependency": "transitive",
@@ -175,21 +175,21 @@
       "dependency": "transitive",
       "description": {
         "name": "built_collection",
-        "sha256": "44922ecebd8e3d0cef743dadd3b54df4e87e2a4c52a29465a1872aa9e192caa8",
+        "sha256": "68c430bce63c47a00d7c978545777d2f6315bb1dbbb098d4f60cfd3148b8bc61",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.2"
+      "version": "6.0.0"
     },
     "built_value": {
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "f87ea98192116f7093cb214551ce1929caae0681fdba282b3d8b4462adee7bb7",
+        "sha256": "c909bcf7b192256e8dc710efb11df369fdf069aa4f0615f49371d00eb0d7679f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.13.0"
+      "version": "8.13.1"
     },
     "butterfly_api": {
       "dependency": "direct main",
@@ -198,7 +198,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "2.6.3"
+      "version": "2.6.4"
     },
     "camera": {
       "dependency": "direct main",
@@ -214,11 +214,11 @@
       "dependency": "transitive",
       "description": {
         "name": "camera_android_camerax",
-        "sha256": "b5e0a2a8e63f2788139379926a9abc3a64eed5e309c1384e5db25b74f15b7307",
+        "sha256": "5fc27a4825281bbd42120041900542bcb6c1c33a2668c22620c372c6a45713cb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.6+1"
+      "version": "0.7.6+4"
     },
     "camera_avfoundation": {
       "dependency": "transitive",
@@ -234,11 +234,11 @@
       "dependency": "transitive",
       "description": {
         "name": "camera_platform_interface",
-        "sha256": "b3083b183ef1daa408d5f0c98c8c7ac0325b490695fb4557ff4210fcf04c5984",
+        "sha256": "c22b8403d7925c6cc6a37fc0cf01f645c1400bdfb0e765f81373a3ac080d93e3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.15.0"
+      "version": "2.15.1"
     },
     "camera_web": {
       "dependency": "transitive",
@@ -284,11 +284,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cli_util",
-        "sha256": "89b8801ba49f8b593fbf2d3e59efd0f566c46cd4ba6837ae2610c72b52a0f899",
+        "sha256": "d074d976edc0137e8730a064b22c8e5ea25c7ef7dde32bd94ab736934fb815f5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "0.6.2"
     },
     "clock": {
       "dependency": "transitive",
@@ -414,18 +414,18 @@
       "dependency": "transitive",
       "description": {
         "name": "cupertino_ui",
-        "sha256": "369e39a1c5c030a6212589c3da1809920b1c2cfade7b02aade7695bfa4b88c3a",
+        "sha256": "97e193a476a8aae209594f9378dfffe4912ab9a4fe9616a8caacdcb788a8133f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.6"
+      "version": "1.1.8"
     },
     "dart_leap": {
       "dependency": "transitive",
       "description": {
         "path": "packages/dart_leap",
-        "ref": "b7787191b0705ff0a22149409b1b360468d9e06d",
-        "resolved-ref": "b7787191b0705ff0a22149409b1b360468d9e06d",
+        "ref": "cbdc0d80a84094f6e93c24e162bb061d7bc040b2",
+        "resolved-ref": "cbdc0d80a84094f6e93c24e162bb061d7bc040b2",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -435,11 +435,11 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_mappable",
-        "sha256": "9515fee2997a47c22a7e55d7c38c63ff395688c0f8152a7b9bd2831b082a6d55",
+        "sha256": "c8f08f9d4ee070b13971e234d2d23240328e7156b6ead7c2dfd567518d2ee8b5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.10.0"
+      "version": "4.11.0"
     },
     "dart_style": {
       "dependency": "transitive",
@@ -455,11 +455,11 @@
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "f7db8504e715b835f5ebe5fe74604ccd961d504c73389a5d8e81bafc2e2f3612",
+        "sha256": "fe6b46eae35441227e9e750656d06a4f40c230fe96e4390da7d7ebc69a60f0b3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.0"
+      "version": "0.8.1"
     },
     "dynamic_color": {
       "dependency": "direct main",
@@ -551,11 +551,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_bloc",
-        "sha256": "cf51747952201a455a1c840f8171d273be009b932c75093020f9af64f2123e38",
+        "sha256": "09b8b12a3b9efb68d8c2b76059e0560d87f1660b0cbea9fa542f652de25c457e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.1.1"
+      "version": "9.1.3"
     },
     "flutter_driver": {
       "dependency": "direct dev",
@@ -693,11 +693,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "455a22036f8d1b7c74f53283c8644d6af2f6f7c9ec72c7b06a2ff70fb3954a54",
+        "sha256": "5b0dd02de78d110e4acaca042e3be80c9b2ec04c1f41a83ca39a717497c7e2d2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.0"
+      "version": "2.5.1"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -761,11 +761,11 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "d4105f50c438c37d0d1372b1fbf1617fe9be398b559fa29d2067756ebbd42b69",
+        "sha256": "b86ef3b76bdc2d22b8080d8e09218d22f636150b55eacf45dd203a94113b190a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "18.1.4"
+      "version": "18.2.0"
     },
     "graphs": {
       "dependency": "transitive",
@@ -801,21 +801,21 @@
       "dependency": "direct main",
       "description": {
         "name": "html",
-        "sha256": "43b67b8f43321ab066817dfac5619596c98bb1b61624e77203bb4351785f9699",
+        "sha256": "14b94413ed6af755e3df5780fb148bb3280e2062fbe68864a9b7ca5f88bc89c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.15.7"
+      "version": "0.15.8"
     },
     "http": {
       "dependency": "direct main",
       "description": {
         "name": "http",
-        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
+        "sha256": "79f17b885a65319586e991fd2a5adaf1cb5d42e2a5c284ed9eb214fb7fa0346c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.7.0"
     },
     "http_multi_server": {
       "dependency": "transitive",
@@ -831,21 +831,21 @@
       "dependency": "transitive",
       "description": {
         "name": "http_parser",
-        "sha256": "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571",
+        "sha256": "4cd9cbf928bc9317e66a752acb5a2bc04b35a69d3297526d6e754eca29b672be",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.2"
+      "version": "4.1.3"
     },
     "idb_shim": {
       "dependency": "direct main",
       "description": {
         "name": "idb_shim",
-        "sha256": "507d8f3154fa4e41165941c5aa8509c6bf155bb30f76ba25a00d1e7ba1dd64c9",
+        "sha256": "34b1edf881c8a4564da6648ff307f11e2b3e643b2fa52898f9374520a8d943f4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.11.3"
+      "version": "2.11.4+1"
     },
     "image": {
       "dependency": "direct main",
@@ -887,21 +887,21 @@
       "dependency": "transitive",
       "description": {
         "name": "jni",
-        "sha256": "2e91e6087291affd10b31b6c872f3e3ac7dc5d93b51b5ba485d930c8f08bde6c",
+        "sha256": "19764f78f6b9e0d40f6395b04649d1046eb57f5ccf05afce50cc63e5a82777b0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.2.1"
     },
     "jni_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "jni_flutter",
-        "sha256": "0dd33d67797560f66e961a6053882d4df54bd345bf063b8fe7ea133f7ad8b191",
+        "sha256": "586594ad345b403bda8a794b0b8a9e34298238b86c2a7d7f15160b092fe9ef3d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.4+1"
+      "version": "1.1.0"
     },
     "jni_util": {
       "dependency": "transitive",
@@ -937,8 +937,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/keybinder",
-        "ref": "401cae032d1d5fb24bde61fae5bdd63d55bb5102",
-        "resolved-ref": "401cae032d1d5fb24bde61fae5bdd63d55bb5102",
+        "ref": "20bc6a31fb0578e31fb9c80689c47175e8d7834c",
+        "resolved-ref": "20bc6a31fb0578e31fb9c80689c47175e8d7834c",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -984,6 +984,16 @@
       "source": "hosted",
       "version": "6.1.0"
     },
+    "listen": {
+      "dependency": "transitive",
+      "description": {
+        "name": "listen",
+        "sha256": "47501a08016a43fcad79252439d723f50f14f88fa7bfd8a177e0a417e5c9e1f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "logging": {
       "dependency": "transitive",
       "description": {
@@ -998,8 +1008,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_file_system",
-        "ref": "ab5e6d74cb9ebbd4f5694274c076cb8fb4d0cd06",
-        "resolved-ref": "ab5e6d74cb9ebbd4f5694274c076cb8fb4d0cd06",
+        "ref": "ee0581bd0cb8a23a6ce27418e4beb49bf47c226a",
+        "resolved-ref": "ee0581bd0cb8a23a6ce27418e4beb49bf47c226a",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1020,8 +1030,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_sysapi",
-        "ref": "0624d6d50d49e16d831e1c1a68875dfa54b9afe0",
-        "resolved-ref": "0624d6d50d49e16d831e1c1a68875dfa54b9afe0",
+        "ref": "2d7125970fbb336802f47feac32fc6b16cfdb8bd",
+        "resolved-ref": "2d7125970fbb336802f47feac32fc6b16cfdb8bd",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1031,11 +1041,11 @@
       "dependency": "direct main",
       "description": {
         "name": "markdown",
-        "sha256": "ee85086ad7698b42522c6ad42fe195f1b9898e4d974a1af4576c1a3a176cada9",
+        "sha256": "da4d5fb01371422ff394014df98687f37f6c1378ee7bbee858050bd3edb222f5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.3.1"
+      "version": "7.4.0"
     },
     "matcher": {
       "dependency": "transitive",
@@ -1061,8 +1071,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/material_leap",
-        "ref": "a2250830a0eec50683f3e484b1b2b12b4c155f67",
-        "resolved-ref": "a2250830a0eec50683f3e484b1b2b12b4c155f67",
+        "ref": "2e9c8aa4daa710563ecec37dcedf4ec4d7a76ecc",
+        "resolved-ref": "2e9c8aa4daa710563ecec37dcedf4ec4d7a76ecc",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1072,11 +1082,11 @@
       "dependency": "direct main",
       "description": {
         "name": "material_ui",
-        "sha256": "474c135fd46b56ff1d35ca982155e8863d28fbc6464d1192acf4ee53a738680e",
+        "sha256": "a18af9f26adffed477925df0217e9a34e0ec932c5a67cc5588a7fa1e21e1cad7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.11.0"
+      "version": "1.13.0"
     },
     "meta": {
       "dependency": "transitive",
@@ -1132,11 +1142,11 @@
       "dependency": "transitive",
       "description": {
         "name": "native_toolchain_rust",
-        "sha256": "dc8e5f20c0cb7052372bc302f075607086d86354b37199e89ec9d3d35589e519",
+        "sha256": "4ebc247bc86c687e7f1a3eaff359cba9d9f9e6fcb9305da04c0c51dd2c751064",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.7"
+      "version": "1.1.2"
     },
     "nested": {
       "dependency": "transitive",
@@ -1235,8 +1245,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/onenote_parser",
-        "ref": "dcccf14111b0305bd1c5051a0e5ae0ed78af4439",
-        "resolved-ref": "dcccf14111b0305bd1c5051a0e5ae0ed78af4439",
+        "ref": "bdf8256e63255cef63dde3f2b9bcb8a552670225",
+        "resolved-ref": "bdf8256e63255cef63dde3f2b9bcb8a552670225",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1356,41 +1366,41 @@
       "dependency": "transitive",
       "description": {
         "name": "pdfium_dart",
-        "sha256": "caf60231f755418e66e76ad0699503b09b03bd8bd8949f1c7a532239c80d7531",
+        "sha256": "b8cfc581c0267075f7052d803a46bbc05c7b3ced8537f432060366edd61679aa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.2"
+      "version": "0.4.4"
     },
     "pdfium_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "pdfium_flutter",
-        "sha256": "4b98ef6d86ada59ad99abd07cf90871929fa733677d6fbcac83a4f575e759ac3",
+        "sha256": "58a7a43d562c29a4f214a35f5c87b3dcb75ebb4b2ea689113a4dc367b08a1842",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.2"
+      "version": "0.4.4"
     },
     "pdfrx": {
       "dependency": "direct main",
       "description": {
         "name": "pdfrx",
-        "sha256": "98041d7076304542d047ada21cd759994ebb097a98f2949be79ddf07b13f006b",
+        "sha256": "820387d60b80dc831d3b557dc4a382f659bf72a6beb2bc726926ec563dba6234",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.12.1"
+      "version": "3.7.0"
     },
     "pdfrx_engine": {
       "dependency": "transitive",
       "description": {
         "name": "pdfrx_engine",
-        "sha256": "67faaaac9de5d0e76c3f5742d943e13731c70a5e3fdabf59e0c9049b10a1c5da",
+        "sha256": "1a03fb2d61263ede11a4335027e72afa7ed30127e6f1e684ad69d043b11f471d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.2"
+      "version": "0.10.7"
     },
     "perfect_freehand": {
       "dependency": "direct main",
@@ -1406,11 +1416,11 @@
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "2f1564aadb14215e478563b5406cb80729d022158c01dc50c96013c2f7eb4790",
+        "sha256": "e26319313eacfffd9bd6050936e8f737348774320a1413df686c5568abfa14f8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.0"
+      "version": "7.3.0"
     },
     "phosphor_flutter": {
       "dependency": "direct main",
@@ -1488,11 +1498,11 @@
       "dependency": "transitive",
       "description": {
         "name": "provider",
-        "sha256": "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272",
+        "sha256": "5dbf77c164cf7730079b62deafe5b9c7f34a800fa2f6c50e60f4a3e5c0feee92",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.1.5+1"
+      "version": "6.1.6"
     },
     "pub_semver": {
       "dependency": "transitive",
@@ -1548,11 +1558,11 @@
       "dependency": "direct main",
       "description": {
         "name": "replay_bloc",
-        "sha256": "1e9bc379bd64a0625ccf080a1618f3a9514ff3a998b7dd7a306379d4303318f3",
+        "sha256": "cca198a9a5b0a480ea0b389ee3c519da9d66bd768e6da09e76aa50ff1e98430b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.0"
+      "version": "0.3.2"
     },
     "rxdart": {
       "dependency": "direct main",
@@ -1628,8 +1638,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/settings_leap",
-        "ref": "52d42f7834b50140282ed23b88d43da421217ec0",
-        "resolved-ref": "52d42f7834b50140282ed23b88d43da421217ec0",
+        "ref": "c4520f2948e8524e2e5545107804711311ef7df3",
+        "resolved-ref": "c4520f2948e8524e2e5545107804711311ef7df3",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1765,11 +1775,11 @@
       "dependency": "transitive",
       "description": {
         "name": "source_helper",
-        "sha256": "279126bce72de3f2b7d4756408a4157988cf6bb4815be551bf55851aa00e9984",
+        "sha256": "d445d96ae8b5e4818bfbc6327a9bb20900382ccfb324a5a3d077b1e068098eb0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "1.6.0"
     },
     "source_span": {
       "dependency": "transitive",
@@ -1836,72 +1846,72 @@
       "dependency": "direct main",
       "description": {
         "path": "api",
-        "ref": "7ac51e6e369070cb0dbabe16364bef4ec52bda35",
-        "resolved-ref": "7ac51e6e369070cb0dbabe16364bef4ec52bda35",
+        "ref": "e532412a7388d2da30e33b2423e3904f30e1c4bc",
+        "resolved-ref": "e532412a7388d2da30e33b2423e3904f30e1c4bc",
         "url": "https://github.com/LinwoodDev/Swamp.git"
       },
       "source": "git",
-      "version": "0.1.1"
+      "version": "0.3.0"
     },
     "sync_http": {
       "dependency": "transitive",
       "description": {
         "name": "sync_http",
-        "sha256": "7f0cd72eca000d2e026bcd6f990b81d0ca06022ef4e32fb257b30d3d1014a961",
+        "sha256": "c98e5af8b82c620279a77463f3559eddd61017cc1c6502b57b62a07fff84b221",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.1"
+      "version": "0.3.2"
     },
     "synchronized": {
       "dependency": "direct main",
       "description": {
         "name": "synchronized",
-        "sha256": "a77637ebe1460f3b48cac89a790d2eb634f0a8593cab0d3f340c6db174ba9b94",
+        "sha256": "3f8b360310b57da8e8e01834f2a8d79568d55f0b14c2b150553830750692e03f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.6.1+1"
+      "version": "3.6.1+2"
     },
     "talker": {
       "dependency": "direct main",
       "description": {
         "name": "talker",
-        "sha256": "8ff6a942960ffdecc659dbf2ae339630ca0484ddc64345c89dd18a30e9d997bd",
+        "sha256": "749e3fe1a2605e7a62f00a014fdfa994a65dff74972f19d9424c01b5823108f3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.2.0"
+      "version": "5.3.0"
     },
     "talker_bloc_logger": {
       "dependency": "direct main",
       "description": {
         "name": "talker_bloc_logger",
-        "sha256": "5a80e841511291b674ff0b98e644fc50b3283098e442fac77ba3fc9a59464505",
+        "sha256": "9c45cc5ff06c2d1e7353dadd5aba59ad8e4b4006ea4123d4fa13b87ada140b82",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.2.0"
+      "version": "5.3.0"
     },
     "talker_flutter": {
       "dependency": "direct main",
       "description": {
         "name": "talker_flutter",
-        "sha256": "ad16695e7543a88e7f8ca0c95612af03c3cd0f62ce063228819c198b443f04fa",
+        "sha256": "e573365691cc3249d682e2a2e0de535aabb4f164500d002612f3cf2e63b4c9cb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.2.0"
+      "version": "5.3.0"
     },
     "talker_logger": {
       "dependency": "transitive",
       "description": {
         "name": "talker_logger",
-        "sha256": "cb06b63799a38afd13887de2f5230b051952a69f0bce5c21c81906d6e8400228",
+        "sha256": "1317a1358b41d20ccb0b87e26be3cf1bbb4d4d215d4cc22e2068599d9292fe67",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.2.0"
+      "version": "5.3.0"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -1917,11 +1927,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
+        "sha256": "0a10344e901e5b2e63819567951cb6a06673ed6b84f40462188ff5a0c41f371f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.12"
+      "version": "0.7.14"
     },
     "toml": {
       "dependency": "transitive",
@@ -1977,11 +1987,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "611e87fb320b70d1dd721dc46af89c98aceccea9b31fde49e084591414e0c610",
+        "sha256": "b8073b1e5173d63afe1a18985a75896d72f759d3bc1817eb1ae8d26e8527cceb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.33"
+      "version": "6.3.35"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
@@ -2037,31 +2047,31 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_windows",
-        "sha256": "6c5ad3f22cd4c38e089b81963b3cd7bb83b111b2df5dce008bb066162f42e429",
+        "sha256": "6c8c27735f7fe778dce3d6e534d3b480ca58ad82432514c9d8c43bf94290e665",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.6"
+      "version": "3.1.7"
     },
     "uuid": {
       "dependency": "transitive",
       "description": {
         "name": "uuid",
-        "sha256": "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd",
+        "sha256": "83dbef912bd344d484f1fabbde8e38e83c81b1a78d77f15d22017325e12ba013",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.6.0"
+      "version": "4.7.0"
     },
     "vector_graphics": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "06081e4f2d8f17c306aa58989520694b463ad411bc7c7b93e76afa3e41ca17ac",
+        "sha256": "51a00c9930636deb1c03e2ea7d47145fcc86e04a8824184f60596f4c94fd125a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.1"
+      "version": "1.3.2"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -2077,11 +2087,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "7d3d604c1ede26711f865f74e9273c5c5504ac449f3d92faa722878dbac88807",
+        "sha256": "921b9ed5fc647a7194dddf5451e97a551fd79077c78cc71577561009f620c061",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.6"
+      "version": "1.3.8"
     },
     "vector_math": {
       "dependency": "transitive",
@@ -2205,7 +2215,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.13.0 <4.0.0",
-    "flutter": "3.47.9"
+    "dart": ">=3.14.0 <4.0.0",
+    "flutter": "3.50.3"
   }
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index ee269b84b37a..44e83d9a4017 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -14,7 +14,6 @@
   media_kit = callPackage ./media_kit { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
   olm = callPackage ./olm { };
-  onenote_parser = callPackage ./onenote_parser { };
   pdfium_dart = callPackage ./pdfium_dart { };
   pdfium_flutter = callPackage ./pdfium_flutter { };
   pdfrx = callPackage ./pdfrx { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix b/pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix
deleted file mode 100644
index 5370ac00c2ef..000000000000
--- a/pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  stdenvNoCC,
-  writeText,
-}:
-
-{ version, src, ... }:
-
-let
-  rustDep = rustPlatform.buildRustPackage {
-    pname = "onenote_parser-rs";
-    inherit version src;
-
-    sourceRoot = "${src.name}/${src.passthru.packageRoot}/rust";
-
-    cargoHash =
-      {
-        _0_0_1 = "sha256-bM+WAuUIWQIj7n/yqWrSRkeXsH8U3ek2jSsFvR6WWrc=";
-      }
-      .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version)} or (throw ''
-        Unsupported version of pub 'onenote_parser': '${version}'
-        Please add cargoHash here. If the cargoHash
-        is the same with existing versions, add an alias here.
-      '');
-  };
-in
-stdenvNoCC.mkDerivation {
-  pname = "onenote_parser";
-  inherit version src;
-  inherit (src) passthru;
-
-  setupHook = writeText "onenote_parser-setup-hook" ''
-    onenoteParserFixupHook() {
-      runtimeDependencies+=('${rustDep}')
-    }
-
-    preFixupHooks+=(onenoteParserFixupHook)
-  '';
-
-  postPatch = ''
-    cp ${(writeText "build.dart" ''
-      import 'package:hooks/hooks.dart';
-
-      void main(List<String> args) async {
-        await build(args, (input, output) async {});
-      }
-    '')} ${src.passthru.packageRoot}/hook/build.dart
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r . $out
-
-    runHook postInstall
-  '';
-}
