From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonora: 0.55.2 -> 1.0.0
Date: Sat, 02 Jan 2027 00:39:25 +0000
Message-ID: <610376.patch.d2f311ce0b85@nixpkgs.nixlore.dev>
In-Reply-To: <610376@nixpkgs.nixlore.dev>
References: <610376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610376/commits/d2f311ce0b85b6c670150107e8b1df8096f6ac43
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonora/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/so/sonora/package.nix b/pkgs/by-name/so/sonora/package.nix
index 24be56e1596c..3fd6263fca43 100644
--- a/pkgs/by-name/so/sonora/package.nix
+++ b/pkgs/by-name/so/sonora/package.nix
@@ -74,15 +74,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   pname = "sonora";
-  version = "0.55.2";
+  version = "1.0.0";
   src = fetchFromGitHub {
     owner = "sonorahq";
     repo = "sonora";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vq/ucKQ811aIyoa8uhPp8RaTVUhaP6OxsO09jtiX1Sw=";
+    hash = "sha256-gesJb5IK5xPmuklVBapMae1YHgBGdqIYzeCR04HXBhA=";
   };
 
-  cargoHash = "sha256-sDetFowzT3McNvz7dbumm2PSeDdMOwawZ7rMSPgDsDY=";
+  cargoHash = "sha256-+DHCCJKOZH2svP/uhZt3OkxalxGdP9EYh6+GL4qkquU=";
 
   env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
     SONORA_SOLOIST_LAUNCHER = soloistLauncher;
@@ -140,13 +140,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Required on darwin because we don't have access to the proprietary Metal shader compiler.
   buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "runtime-shaders" ];
 
-  postPatch =
-    # gpui_platform_apple's build script looks for gpui at ../gpui, but the vendored directory has the version in its name.
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace $cargoDepsCopy/*/gpui_platform_apple-*/build.rs \
-        --replace-fail '"../gpui"' 'concat!("../gpui-", env!("CARGO_PKG_VERSION"))'
-    '';
-
   postInstall =
     let
       licenseDir =
