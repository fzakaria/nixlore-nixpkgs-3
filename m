From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system3-sdl2: 1.8.0 -> 1.9.0
Date: Fri, 25 Dec 2026 15:38:57 +0000
Message-ID: <607262.patch.48669f0a7d6b@nixpkgs.nixlore.dev>
In-Reply-To: <607262@nixpkgs.nixlore.dev>
References: <607262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607262/commits/48669f0a7d6b6d3440200e98ccd6677482c71c40
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sy/system3-sdl2/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sy/system3-sdl2/package.nix b/pkgs/by-name/sy/system3-sdl2/package.nix
index 5a73fdecc660..3f6077e2acf4 100644
--- a/pkgs/by-name/sy/system3-sdl2/package.nix
+++ b/pkgs/by-name/sy/system3-sdl2/package.nix
@@ -4,18 +4,17 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  SDL2,
-  SDL2_ttf,
-  libx11,
   nlohmann_json,
   rtmidi,
+  sdl3,
+  sdl3-ttf,
   versionCheckHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "system3-sdl2";
-  version = "1.8.0";
+  version = "1.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "system3-sdl2";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-LvxxeX8y+9dg7mc9cAMs95RHq/Hlm/HDyOi49VG9WGU=";
+    hash = "sha256-JcbMhuKbABqbRyjkjBsrSyXY2RSazj9MaEhFA7n+OPE=";
   };
 
   nativeBuildInputs = [
@@ -34,12 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_ttf
     nlohmann_json
     rtmidi
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ libx11 ];
+    sdl3
+    sdl3-ttf
+  ];
+
+  cmakeFlags = [ (lib.cmakeFeature "SYSTEM3_SDL_VERSION" "3") ];
 
   # RtMidi 6.0.0 aborts when CoreMIDI is unavailable, as in the darwin sandbox
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
