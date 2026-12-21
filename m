From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.7 -> 1.1.0
Date: Mon, 21 Dec 2026 17:14:04 +0000
Message-ID: <605620.patch.381abc91c140@nixpkgs.nixlore.dev>
In-Reply-To: <605620@nixpkgs.nixlore.dev>
References: <605620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605620/commits/381abc91c140e8515a10e940cc88dcf240f8a9e9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rustfs/rustfs/compare/1.0.7...1.1.0

Changelog: https://github.com/rustfs/rustfs/releases/tag/1.1.0
---
 pkgs/by-name/ru/rustfs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 36838125f5f3..8f81dcf45174 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -21,7 +21,7 @@ let
 
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.44";
+    version = "0.1.52";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -29,14 +29,14 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-On6/u6MpKhM8ZAp6I8En51mKISXDxqMlD48phBUVKNo=";
+      hash = "sha256-BmQls4tLMCSp4MGQCA8QHNbMk7uh6aRIbAkrS8jpbls=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-eSgTflo5B+3NpYWUo2P2JtbrObs+YUAQeNGMYxIvN3Y=";
+      hash = "sha256-/WajWiWPIfSPx23eV0gDcnaxs9MOZtJ5HbQh697tCRY=";
     };
 
     nativeBuildInputs = [
@@ -58,14 +58,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.7";
+  version = "1.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-1EhpIpNsi/1yG3t5mjW4d3y7CiEzlMEHuubniM49N/I=";
+    hash = "sha256-AttJ4goH2Dhdxoejg0drk296T6MjBWs+cX8ewo93hSk=";
   };
 
   postPatch = ''
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -rL ${finalAttrs.console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-NFA4sFA+NpH1Qx2U0x/ThRHg34oPYvM9IddOvoip8X4=";
+  cargoHash = "sha256-pf4FhC5dEEFm67v+71S4I6t2hEmmleB0hWQXRvsVfmg=";
 
   nativeBuildInputs = [
     pkg-config
