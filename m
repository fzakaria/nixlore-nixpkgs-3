From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] treewide: pin newly broken packages to pnpm_11_27_0
Date: Sat, 19 Dec 2026 14:14:21 +0000
Message-ID: <604673.patch.412fdee0a00c@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673/commits/412fdee0a00c28e2ecd2dadb0c7293f20d09b4e6
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading pnpm_11, some packages didn't work properly anymore. Pin
them to the (now insecure) previous version.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/de/deadlock-mod-manager/package.nix | 8 ++++----
 pkgs/by-name/ka/karakeep/package.nix             | 6 +++---
 pkgs/by-name/n8/n8n/package.nix                  | 6 +++---
 pkgs/by-name/re/readest/package.nix              | 6 +++---
 pkgs/by-name/vu/vue-language-server/package.nix  | 4 ++--
 pkgs/development/tools/pnpm/default.nix          | 8 ++++++++
 pkgs/top-level/all-packages.nix                  | 1 +
 7 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index e40142d4a5f3..6e2e47a14ab4 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -7,7 +7,7 @@
   cargo-tauri,
   cef-binary,
   nodejs,
-  pnpm_11,
+  pnpm_11_27_0,
   fetchPnpmDeps,
   pnpmConfigHook,
   pkg-config,
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_27_0
     pkg-config
     protobuf
     wrapGAppsHook3
@@ -169,7 +169,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       version
       src
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_27_0;
     fetcherVersion = 4;
     sourceRoot = "source";
     hash = "sha256-qgT14GNFoBCNMOIUWkmcuTYyMJ2nPtpuZ/+VNB2YwC8=";
@@ -214,7 +214,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   }
   // lib.optionalAttrs withCef {
     # Makes tauri-cli skip its npm/Rust version check, as when run via pnpm upstream
-    npm_config_user_agent = "pnpm/${pnpm_11.version} npm/? node/v${nodejs.version} linux x64";
+    npm_config_user_agent = "pnpm/${pnpm_11_27_0.version} npm/? node/v${nodejs.version} linux x64";
     CEF_PATH = "${cefDist}";
   };
 
diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 3b89c9e6d5a0..5a67bf181669 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -12,7 +12,7 @@
   python3,
   srcOnly,
   removeReferencesTo,
-  pnpm_11,
+  pnpm_11_27_0,
   fetchPnpmDeps,
   pnpmConfigHook,
   versionCheckHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     node-gyp
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_27_0
   ];
 
   buildInputs = [
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_27_0;
     fetcherVersion = 4;
     hash = "sha256-NdJtw0RoGVlXaxGnpPF09P2H+xhfH1antgmUJz0kzFE=";
   };
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 90aefea770fa..d8f018d84bd8 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -4,7 +4,7 @@
   nixosTests,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_11_27_0,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -38,14 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_27_0;
     fetcherVersion = 4;
     hash = "sha256-yL95w+Jd5I5R6r/qNihvAJ4MX2LMyS9ICZzJnLxHR4s=";
   };
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_27_0
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
     makeWrapper
diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 688e212017b1..5cd6f059be04 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -22,7 +22,7 @@
   openssl,
   pkg-config,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_27_0,
   rustPlatform,
   wrapGAppsHook3,
   xdg-utils,
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pnpmRoot = "../..";
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_27_0;
     fetcherVersion = 5;
     hash = "sha256-sFWLTnf5WHNv2qVNkJbZD2iXSXBH3jvTOEdKLjwK7V4=";
   };
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     pkg-config
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_27_0
     rustPlatform.bindgenHook
     wrapGAppsHook3
   ];
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index cc1ec17a3f1c..a81309217645 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_27_0,
   nodejs-slim,
   nix-update-script,
   makeBinaryWrapper,
@@ -12,7 +12,7 @@
   vue-language-server,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_27_0;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 374dcb8c5394..9813553561ca 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -49,6 +49,14 @@ let
       version = "10.34.7";
       hash = "sha256-xyn2U44AXSNIiZEEZv0cTESv+wso6obZP8+IqhrvppQ=";
     };
+    "11_27_0" = {
+      version = "11.27.0";
+      hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
+      knownVulnerabilities = [
+        "CVE-2026-151531"
+        "CVE-2026-151532"
+      ];
+    };
     "11" = {
       version = "11.29.1";
       hash = "sha256-gNs8Vqk+kVJo6eD0TPmN9BvoEaABS8Abu5wacy/CEc8=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41539452de06..5a5641bb70ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2382,6 +2382,7 @@ with pkgs;
     pnpm_10_29_2
     pnpm_10_34_0
     pnpm_10
+    pnpm_11_27_0
     pnpm_11
     pnpm_12
     ;
