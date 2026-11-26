From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] rustdesk-flutter: modernize
Date: Thu, 26 Nov 2026 14:41:49 +0000
Message-ID: <593662.patch.0e4732687866@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/0e4732687866ab7cfd8674fe00d3e683dbe56b42
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144149.hL7ueqiS00QJHT-wV5Suti8BBq9FW44nOfxF8dgfE9o@z>

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 64ecf96d8dd2..0720fc592b3c 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -38,14 +38,14 @@
   wayland-scanner,
 }:
 let
-  flutterRustBridge = rustPlatform.buildRustPackage rec {
+  flutterRustBridge = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "flutter_rust_bridge_codegen";
     version = "1.80.1"; # https://github.com/rustdesk/rustdesk/blob/1.5.0/.github/workflows/bridge.yml#L10
 
     src = fetchFromGitHub {
       owner = "fzyzcjy";
       repo = "flutter_rust_bridge";
-      rev = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-SbwqWapJbt6+RoqRKi+wkSH1D+Wz7JmnVbfcfKkjt8Q=";
     };
 
@@ -59,7 +59,7 @@ let
       "flutter_rust_bridge_codegen"
     ];
     doCheck = false;
-  };
+  });
 
   ffigen = callPackage ./ffigen {
     flutter = flutter329;
@@ -68,19 +68,18 @@ let
   sharedLibraryExt = rustc.stdenv.hostPlatform.extensions.sharedLibrary;
 
 in
-flutter329.buildFlutterApplication rec {
+flutter329.buildFlutterApplication (finalAttrs: {
   pname = "rustdesk";
   version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk";
-    tag = version;
+    tag = finalAttrs.version;
     fetchSubmodules = true;
     hash = "sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=";
   };
 
-  strictDeps = true;
   env.VCPKG_ROOT = "/homeless-shelter"; # idk man, makes the build go since https://github.com/21pages/hwcodec/commit/1873c34e3da070a462540f61c0b782b7ab15dc84
   env.OPENSSL_NO_VENDOR = true;
   # upstream sets rpath = true, which keeps all of rustc in the closure
@@ -91,7 +90,7 @@ flutter329.buildFlutterApplication rec {
   stripAllList = [ "app/rustdesk/lib/librustdesk.so" ];
 
   # Configure the Flutter/Dart build
-  sourceRoot = "${src.name}/flutter";
+  sourceRoot = "${finalAttrs.src.name}/flutter";
   # curl -sL https://raw.githubusercontent.com/rustdesk/rustdesk/1.5.0/flutter/pubspec.lock | yq > pubspec.lock.json
   # Then add flutter_test, fake_async, leak_tracker*, vm_service SDK deps manually
   pubspecLock = lib.importJSON ./pubspec.lock.json;
@@ -100,7 +99,7 @@ flutter329.buildFlutterApplication rec {
   # Configure the Rust build
   cargoRoot = "..";
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
@@ -269,7 +268,7 @@ flutter329.buildFlutterApplication rec {
   meta = {
     description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
     homepage = "https://rustdesk.com";
-    changelog = "https://github.com/rustdesk/rustdesk/releases/${version}";
+    changelog = "https://github.com/rustdesk/rustdesk/releases/${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       das_j
@@ -279,4 +278,4 @@ flutter329.buildFlutterApplication rec {
     mainProgram = "rustdesk";
     platforms = lib.platforms.linux; # should work on darwin as well but I have no machine to test with
   };
-}
+})
