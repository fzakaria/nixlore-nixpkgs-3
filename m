From: "br4yd" <info@braydmedia.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ente-desktop: address review feedback
Date: Mon, 21 Dec 2026 21:22:07 +0000
Message-ID: <605720.patch.e2d71e971f44@nixpkgs.nixlore.dev>
In-Reply-To: <605720@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720/commits/e2d71e971f4497078dd05eedc2c50eb2417abe71
X-GitHub-Login: br4yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: wrenchd <hello@wrenchd.dev>
---
 pkgs/by-name/en/ente-desktop/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index ea27cfc2aabb..3a053bf24787 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -85,12 +85,6 @@ let
           substituteInPlace $(grep -lF "wasm-pack " packages/wasm/*/package.json) \
             --replace-fail "wasm-pack " ${lib.escapeShellArg "${wasm-pack}/bin/wasm-pack "}
 
-          # The cast bindings disable reference-types and rebuild std with nightly
-          # `-Z build-std` to support Chromecast browsers. Within the desktop app
-          # they only run in Electron, so build them with the stable toolchain.
-          substituteInPlace packages/wasm/cast/package.json \
-            --replace-fail " -- -Z build-std=panic_abort,std" ""
-          rm ../rust/bindings/wasm/cast/.cargo/config.toml
         '';
       };
 in
@@ -246,7 +240,7 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Desktop (Electron) client for Ente Photos";
     homepage = "https://ente.io/";
-    changelog = "https://github.com/ente-io/photos-desktop/releases";
+    changelog = "https://github.com/ente/photos-desktop/releases";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       pinpox
@@ -256,7 +250,6 @@ buildNpmPackage (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
-      "x86_64-darwin"
       "aarch64-darwin"
     ];
   };
