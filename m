From: "everdro1d" <everdro1d-github@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] inkycap: 26.10.8 -> 26.12.2
Date: Sun, 11 Jan 2026 05:17:34 +0000
Message-ID: <478929.patch.e44986d4aef7@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/e44986d4aef760299db55e7f37e844a0d483551b
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inkycap/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
index 2327c3f8f566..df248ca1900a 100644
--- a/pkgs/by-name/in/inkycap/package.nix
+++ b/pkgs/by-name/in/inkycap/package.nix
@@ -28,7 +28,7 @@ assert (builtins.compareVersions requiredTinymistVersion tinymist.version) <= 0;
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inkycap";
-  version = "26.10.8";
+  version = "26.12.2";
   __structuredAttrs = true;
 
   src = fetchFromForgejo {
@@ -36,13 +36,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "InkyCap";
     repo = "app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9+VvDR9bq2PD4n6k2eGN/9g8EpXpiT5402gRaP4ZuLc=";
+    hash = "sha256-XZqg6soPDfiB5w4UaEtE/tJrSoYtzbAq/ux+gQj0Wbg=";
   };
 
   cargoRoot = "src-tauri";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-RiIKrRH71DDo2dy0EdXys/CB7wM3hLYCb+FZRl8Lsv8=";
+    hash = "sha256-gniOVfZbtfQ/FoSMKGGHKRvm4dXLkOVju4YtbdNNgsA=";
   };
   buildAndTestSubdir = "src-tauri";
 
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pname = "inkycap-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-MAFqX8nNW9qFAQp/db0k1OUULwlT8AtP0COz/N6r8qY=";
+    npmDepsHash = "sha256-NJCZQry0BeLLN59piOme2DskRfthLVpZbpSWa2ryxeY=";
 
     # The npm hook installs with `npm ci --ignore-scripts`, so the
     # postinstall script (patch-package) never runs. Apply the patches
