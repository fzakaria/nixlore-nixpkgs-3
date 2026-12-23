From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] liblcf: 0.8.1 -> 0.8.2; easyrpg-player: 0.8.1.1 -> 0.8.2; libretro.easyrpg: 0.8.1.1 -> 0.8.2
Date: Wed, 23 Dec 2026 18:34:03 +0000
Message-ID: <606572.patch.8e005ccd4e80@nixpkgs.nixlore.dev>
In-Reply-To: <606572@nixpkgs.nixlore.dev>
References: <606572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606572/commits/8e005ccd4e80f944bf6d9bb48a987769f0ab7af5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/EasyRPG/liblcf/compare/0.8.1...0.8.2
Diff: https://github.com/EasyRPG/Player/compare/0.8.1.1...0.8.2

Changelog: https://github.com/EasyRPG/liblcf/releases/tag/0.8.2
Changelog: https://github.com/EasyRPG/Player/releases/tag/0.8.2
---
 pkgs/by-name/ea/easyrpg-player/package.nix       |  7 +++----
 pkgs/by-name/li/liblcf/package.nix               | 16 ++++++----------
 .../li/libretroPackages/cores/easyrpg.nix        |  4 ++--
 3 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index f55b744413fe..7fcf3de528b9 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -35,7 +35,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "easyrpg-player";
-  version = "0.8.1.1";
+  version = "0.8.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -44,7 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "EasyRPG";
     repo = "Player";
     tag = finalAttrs.version;
-    hash = "sha256-fYSpFhqETkQhRK1/Uws0fWWdCr35+1J4vCPX9ZiQ3ZA=";
+    hash = "sha256-9bjL+agKXn6zYkJY6keXQJcxF6hzgSfGvYy9T+hBo0E=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
@@ -81,8 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "PLAYER_ENABLE_TESTS" finalAttrs.doCheck)
-    # TODO: remove the below once SDL3 becomes default next major release
-    (lib.cmakeFeature "PLAYER_TARGET_PLATFORM" "SDL3")
     # Defaults to the build date, which is always 1980-01-01 in the sandbox
     (lib.cmakeFeature "PLAYER_VERSION_APPEND" "")
   ];
diff --git a/pkgs/by-name/li/liblcf/package.nix b/pkgs/by-name/li/liblcf/package.nix
index f24fb2b2366f..24f70e141dff 100644
--- a/pkgs/by-name/li/liblcf/package.nix
+++ b/pkgs/by-name/li/liblcf/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoreconfHook,
+  cmake,
   expat,
   icu,
   inih,
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblcf";
-  version = "0.8.1";
+  version = "0.8.2";
 
   # nixpkgs-update: no auto update
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "EasyRPG";
     repo = "liblcf";
     tag = finalAttrs.version;
-    hash = "sha256-jIk55+n8wSk3Z3FPR18SE7U3OuWwmp2zJgvSZQBB2l0=";
+    hash = "sha256-s0L590LWNY8kXkKSCzAjpxhfbi0qqEvpWikdKBTNUW4=";
   };
 
   outputs = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    autoreconfHook
+    cmake
     pkg-config
   ];
 
@@ -42,14 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     inih
   ];
 
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail "[icu-i18n]" "[icu-i18n icu-uc]"
-  '';
-
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  enableParallelBuilding = true;
+
   enableParallelChecking = true;
+
   passthru.tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
 
   meta = {
diff --git a/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix b/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
index 288204631657..5dbcc9e0bbe1 100644
--- a/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
@@ -31,13 +31,13 @@
 mkLibretroCore rec {
   core = "easyrpg";
   # liblcf needs to be updated before this.
-  version = "0.8.1.1";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "EasyRPG";
     repo = "Player";
     rev = version;
-    hash = "sha256-2a8IdYP6Suc8a+Np5G+xoNzuPxkk9gAgR+sjdKUf89M=";
+    hash = "sha256-9bjL+agKXn6zYkJY6keXQJcxF6hzgSfGvYy9T+hBo0E=";
     fetchSubmodules = true;
   };
 
