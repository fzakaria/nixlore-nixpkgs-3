From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsystem35-sdl2: 2.20.0 -> 2.21.0
Date: Fri, 25 Dec 2026 15:24:34 +0000
Message-ID: <607255.patch.eadc8c97c2fc@nixpkgs.nixlore.dev>
In-Reply-To: <607255@nixpkgs.nixlore.dev>
References: <607255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607255/commits/eadc8c97c2fc8e07723a61d39d2d9c0a7b5403ac
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/xs/xsystem35-sdl2/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xs/xsystem35-sdl2/package.nix b/pkgs/by-name/xs/xsystem35-sdl2/package.nix
index 15f2e2dd6f27..0a42f3156705 100644
--- a/pkgs/by-name/xs/xsystem35-sdl2/package.nix
+++ b/pkgs/by-name/xs/xsystem35-sdl2/package.nix
@@ -6,13 +6,13 @@
   cmake,
   gettext,
   pkg-config,
-  SDL2,
-  SDL2_mixer,
   cjson,
   freetype,
   libintl,
   libwebp,
   portmidi,
+  sdl3,
+  sdl3-mixer,
   zlib,
   versionCheckHook,
   nix-update-script,
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xsystem35-sdl2";
-  version = "2.20.0";
+  version = "2.21.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "kichikuou";
     repo = "xsystem35-sdl2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tC6YlrFMbADMjpy/zInXmiYxGp6WT5jjc5qV3kW/9Wk=";
+    hash = "sha256-vaA0GffiEsLoUNlq39W/jsQU9i1GGcmidl3A9uMmypc=";
   };
 
   nativeBuildInputs = [
@@ -40,16 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_mixer
     cjson
     freetype
     libintl
     libwebp
     portmidi
+    sdl3
+    sdl3-mixer
     zlib
   ];
 
+  cmakeFlags = [ (lib.cmakeFeature "XSYSTEM35_SDL_VERSION" "3") ];
+
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
