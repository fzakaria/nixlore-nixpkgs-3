From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] readest: sort package arguments and build inputs
Date: Sun, 20 Dec 2026 01:29:15 +0000
Message-ID: <604890.patch.ac39dd1aa604@nixpkgs.nixlore.dev>
In-Reply-To: <604890@nixpkgs.nixlore.dev>
References: <604890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604890/commits/ac39dd1aa604a43b0f29e540094b081bd7aa6963
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readest/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 203cdc8d7749..1d762bd15355 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   alsa-lib,
   autoPatchelfHook,
   cargo-tauri,
@@ -7,6 +6,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   gtk3,
+  lib,
   libpulseaudio,
   librsvg,
   libx11,
@@ -18,8 +18,8 @@
   nodejs,
   openssl,
   pkg-config,
-  pnpmConfigHook,
   pnpm_11,
+  pnpmConfigHook,
   rustPlatform,
   wrapGAppsHook3,
   xdg-utils,
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   pnpmRoot = "../..";
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs) pname src version;
     pnpm = pnpm_11;
     fetcherVersion = 5;
     hash = "sha256-IKEhkEWNI1jclessSFKxUNmDnGtiLRhntVX9tEzeC2Y=";
@@ -114,8 +114,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo-tauri.hook
     nodejs
     pkg-config
-    pnpmConfigHook
     pnpm_11
+    pnpmConfigHook
     rustPlatform.bindgenHook
     wrapGAppsHook3
   ];
