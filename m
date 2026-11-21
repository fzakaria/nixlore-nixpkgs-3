From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] gitify: 8.2.0 -> 8.4.0
Date: Sat, 21 Nov 2026 12:31:49 +0000
Message-ID: <591265.patch.fd45f35b435d@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/fd45f35b435d84b49ca3bb7ed5233bb99cec8b34
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gitify-app/gitify/releases/tag/v8.3.0
https://github.com/gitify-app/gitify/releases/tag/v8.4.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/gi/gitify/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
index 380b5d67c3d4..aa5edc1cf039 100644
--- a/pkgs/by-name/gi/gitify/package.nix
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -5,8 +5,8 @@
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  nodejs_24,
-  electron_44,
+  nodejs-slim_26,
+  electron_45,
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
@@ -16,23 +16,25 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_11;
-  nodejs = nodejs_24;
-  electron = electron_44;
+  nodejs-slim = nodejs-slim_26;
+  pnpm = pnpm_11.override {
+    inherit nodejs-slim;
+  };
+  electron = electron_45;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitify";
-  version = "8.2.0";
+  version = "8.4.0";
 
   src = fetchFromGitHub {
     owner = "gitify-app";
     repo = "gitify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KzirrOKuJHMVsNCC3J3YKjRE4H7gtSelPrnnzxntLM0=";
+    hash = "sha256-v3Ipx2z/+HDBEXvGo27/QLR2OzljGaZPG/lROu91WDI=";
   };
 
   nativeBuildInputs = [
-    nodejs
+    nodejs-slim
     pnpmConfigHook
     pnpm
     copyDesktopItems
@@ -50,8 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-ShMuQ4GG0MAhHrk4YhLC2EMziWIKkZaYjuAaajZWURk=";
+    fetcherVersion = 5;
+    hash = "sha256-mM1LhimXdGP/PCK4XP/MBDsYDozGwyCrvBMPpWtdMVU=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
