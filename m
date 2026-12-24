From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mgba: 0.10.5 -> 0.11.0
Date: Thu, 24 Dec 2026 06:08:41 +0000
Message-ID: <606794.patch.f1b3ed4d0b29@nixpkgs.nixlore.dev>
In-Reply-To: <606794@nixpkgs.nixlore.dev>
References: <606794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606794/commits/f1b3ed4d0b29d981fff43e8f03ad515405cb9d81
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgba/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
index 6834c5243eee..d324ebfb9cce 100644
--- a/pkgs/by-name/mg/mgba/package.nix
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  SDL2,
+  sdl3,
   cmake,
   fetchFromGitHub,
   ffmpeg,
@@ -8,10 +8,10 @@
   libedit,
   elfutils,
   libepoxy,
-  libsForQt5,
   libzip,
   lua5_2_compat,
   minizip,
+  qt6,
   pkg-config,
   stdenv,
   wrapGAppsHook3,
@@ -20,7 +20,7 @@
 
 let
   lua = lua5_2_compat;
-  inherit (libsForQt5)
+  inherit (qt6)
     qtbase
     qtmultimedia
     qttools
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mgba";
-  version = "0.10.5";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "mgba-emu";
     repo = "mgba";
     tag = finalAttrs.version;
-    hash = "sha256-Za2o06odeisnrE3i7w54OeaPXHscZAaD1+EXii7bnuk=";
+    hash = "sha256-j7FPxWDSGkXc20i8Qq4z0F12gVOLp+nmBSh4Rp9iA+o=";
   };
 
   outputs = [
@@ -48,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    SDL2
     cmake
     pkg-config
     wrapGAppsHook3
@@ -56,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
+    sdl3
     ffmpeg
     libedit
     elfutils
@@ -72,8 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
 
   cmakeFlags = [
-    # TODO: drop in the next version bump
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
     (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
   ];
 
