From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] yubioath-flutter: modernize
Date: Thu, 26 Nov 2026 14:41:42 +0000
Message-ID: <593662.patch.15a0905d17a2@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/15a0905d17a2ca5cd999511ddce2ae70bb63425c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144142.cMM6wCrmurpOhAEkFoF5612fKoNEXS3unLeehSy1P1s@z>

---
 pkgs/by-name/yu/yubioath-flutter/helper.nix  |  2 ++
 pkgs/by-name/yu/yubioath-flutter/package.nix | 16 +++++++++-------
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/yu/yubioath-flutter/helper.nix b/pkgs/by-name/yu/yubioath-flutter/helper.nix
index e3c82352d4fd..ec77a331e00c 100644
--- a/pkgs/by-name/yu/yubioath-flutter/helper.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/helper.nix
@@ -29,4 +29,6 @@ rustPlatform.buildRustPackage {
     install -d $out/libexec/helper
     ln -fs $out/bin/authenticator-helper $out/libexec/helper/authenticator-helper
   '';
+
+  __structuredAttrs = true;
 }
diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index b9b40358eab4..000840a1551f 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -14,14 +14,14 @@
   nix-update-script,
 }:
 
-flutter347.buildFlutterApplication rec {
+flutter347.buildFlutterApplication (finalAttrs: {
   pname = "yubioath-flutter";
   version = "7.5.0";
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubioath-flutter";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-QBxb5xm2K7UaAhK7UwIlIrLQNkERc0jpBQEhv1/Z/9s=";
     fetchSubmodules = true;
   };
@@ -34,7 +34,7 @@ flutter347.buildFlutterApplication rec {
     rm -f pubspec.lock
 
     substituteInPlace linux/CMakeLists.txt \
-      --replace-fail "../build/linux/helper" "${passthru.helper}/libexec/helper"
+      --replace-fail "../build/linux/helper" "${finalAttrs.passthru.helper}/libexec/helper"
   '';
 
   nativeBuildInputs = [ removeReferencesTo ];
@@ -52,7 +52,7 @@ flutter347.buildFlutterApplication rec {
 
   postInstall = ''
     # Swap the authenticator-helper symlink with the correct symlink.
-    ln -fs "${passthru.helper}/bin/authenticator-helper" "$out/app/$pname/helper/authenticator-helper"
+    ln -fs "${finalAttrs.passthru.helper}/bin/authenticator-helper" "$out/app/$pname/helper/authenticator-helper"
 
     # Move the icon.
     install -Dm444 $out/app/$pname/linux_support/com.yubico.yubioath.png $out/share/icons/hicolor/128x128/apps/com.yubico.yubioath.png
@@ -82,12 +82,14 @@ flutter347.buildFlutterApplication rec {
   ];
 
   passthru = {
-    helper = python3Packages.callPackage ./helper.nix { inherit src version meta; };
+    helper = python3Packages.callPackage ./helper.nix { inherit (finalAttrs) src version meta; };
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          inherit src;
+          inherit (finalAttrs) src;
           nativeBuildInputs = [ yq-go ];
+          strictDeps = true;
+          __structuredAttrs = true;
         }
         ''
           yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
@@ -117,4 +119,4 @@ flutter347.buildFlutterApplication rec {
       "aarch64-linux"
     ];
   };
-}
+})
