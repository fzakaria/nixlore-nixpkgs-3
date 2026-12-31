From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woof-doom: cleanup
Date: Thu, 31 Dec 2026 01:42:10 +0000
Message-ID: <609673.patch.6609c1211ee2@nixpkgs.nixlore.dev>
In-Reply-To: <609673@nixpkgs.nixlore.dev>
References: <609673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609673/commits/6609c1211ee2a6e9ba5a88b240080ef08f6d98f3
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woof-doom/package.nix | 44 ++++++++++++++-------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/wo/woof-doom/package.nix b/pkgs/by-name/wo/woof-doom/package.nix
index 8281f62602c5..c20ac63e3795 100644
--- a/pkgs/by-name/wo/woof-doom/package.nix
+++ b/pkgs/by-name/wo/woof-doom/package.nix
@@ -2,22 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  alsa-lib,
   cmake,
-  pkg-config,
-  sdl3,
-  openal,
-  libsndfile,
+  discord-rpc,
   fluidsynth,
-  alsa-lib,
-  libxmp,
   libebur128,
+  libsndfile,
   libspng,
+  libxmp,
   miniz,
-  python3,
-  yyjson,
-  discord-rpc,
   nix-update-script,
+  openal,
+  pkg-config,
+  python3,
+  sdl3,
   versionCheckHook,
+  yyjson,
   withDiscordRpc ? true,
 }:
 
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "woof-doom";
   version = "16.0.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "woof";
@@ -39,28 +42,27 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    sdl3
     fluidsynth
+    libebur128
     libsndfile
     libspng
     libxmp
-    libebur128
     miniz
     openal
+    sdl3
     yyjson
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-  ]
-  ++ lib.optional withDiscordRpc discord-rpc;
-
-  __structuredAttrs = true;
-  strictDeps = true;
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
+  ++ lib.optionals withDiscordRpc [ discord-rpc ];
 
   cmakeFlags = [
     (lib.cmakeBool "WITH_DISCORD_RPC" withDiscordRpc)
+    (lib.cmakeBool "WITH_FLUIDSYNTH" true)
+    (lib.cmakeBool "WITH_SNDFILE" true)
+    (lib.cmakeBool "WITH_XMP" true)
   ];
 
+  doCheck = false;
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -73,11 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Doom source port based on Boom/MBF";
-    homepage = "https://github.com/fabiangreffrath/woof";
-    changelog = "https://github.com/fabiangreffrath/woof/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    homepage = "https://fabiangreffrath.github.io/woof/";
+    changelog = "https://github.com/fabiangreffrath/woof/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ keenanweaver ];
-    mainProgram = "woof";
     platforms = lib.platforms.unix;
+    mainProgram = "woof";
   };
 })
