From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mgba: cosmetic refactor
Date: Thu, 24 Dec 2026 06:08:43 +0000
Message-ID: <606794.patch.d5105ff2afde@nixpkgs.nixlore.dev>
In-Reply-To: <606794@nixpkgs.nixlore.dev>
References: <606794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606794/commits/d5105ff2afdee657699193eb58f24a5c1fe4fae8
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgba/package.nix | 35 ++++++++++++++++----------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
index 417a777283c6..103c110c9aab 100644
--- a/pkgs/by-name/mg/mgba/package.nix
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -1,52 +1,51 @@
 {
   lib,
-  sdl3,
-  cmake,
+  stdenv,
   fetchFromGitHub,
-  ffmpeg,
+  cmake,
   discord-rpc,
-  libedit,
   elfutils,
+  ffmpeg,
+  libedit,
   libepoxy,
   libzip,
   lua5_2_compat,
   minizip,
-  qt6,
   pkg-config,
-  stdenv,
+  qt6,
+  sdl3,
   wrapGAppsHook3,
   enableDiscordRpc ? false,
 }:
-
 let
   lua = lua5_2_compat;
   inherit (qt6)
     qtbase
     qtmultimedia
     qttools
-    wrapQtAppsHook
     qtwayland
+    wrapQtAppsHook
     ;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mgba";
   version = "0.11.0";
 
-  src = fetchFromGitHub {
-    owner = "mgba-emu";
-    repo = "mgba";
-    tag = finalAttrs.version;
-    hash = "sha256-j7FPxWDSGkXc20i8Qq4z0F12gVOLp+nmBSh4Rp9iA+o=";
-  };
-
   outputs = [
-    "out"
     "dev"
     "doc"
     "lib"
     "man"
+    "out"
   ];
 
+  src = fetchFromGitHub {
+    owner = "mgba-emu";
+    repo = "mgba";
+    tag = finalAttrs.version;
+    hash = "sha256-j7FPxWDSGkXc20i8Qq4z0F12gVOLp+nmBSh4Rp9iA+o=";
+  };
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -55,10 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    sdl3
+    elfutils
     ffmpeg
     libedit
-    elfutils
     libepoxy
     libzip
     lua
@@ -66,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtmultimedia
     qttools
+    sdl3
   ]
   ++ lib.optionals enableDiscordRpc [ discord-rpc ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
