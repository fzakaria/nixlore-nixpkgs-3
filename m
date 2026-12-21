From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] game-music-emu: 0.6.5 -> 0.6.6
Date: Mon, 21 Dec 2026 16:00:29 +0000
Message-ID: <605594.patch.8c8ef7a53914@nixpkgs.nixlore.dev>
In-Reply-To: <605594@nixpkgs.nixlore.dev>
References: <605594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605594/commits/8c8ef7a539146f01c1831ae8f0e176a389bdbfe0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit c2f8fab4f36ab04d1a58a79b9c6b8d953b603ac4)
---
 pkgs/by-name/ga/game-music-emu/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
index db8d4c7b4f30..28748a28791d 100644
--- a/pkgs/by-name/ga/game-music-emu/package.nix
+++ b/pkgs/by-name/ga/game-music-emu/package.nix
@@ -2,31 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
+  nix-update-script,
   removeReferencesTo,
   zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.6.5";
+  version = "0.6.6";
   pname = "game-music-emu";
 
   src = fetchFromGitHub {
     owner = "libgme";
     repo = "game-music-emu";
     tag = finalAttrs.version;
-    hash = "sha256-zn1t0oDj8hz/sfbG7lrstkv2Kf6cL7zAEMpIu9X4dyQ=";
+    hash = "sha256-glkYK9mb5cwO/1O+MW6iZEeZRu65uXfeQ/g8mV9cmdU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-111152.patch";
-      url = "https://github.com/libgme/game-music-emu/commit/ae10a8f05479e3c8f80429e7a59759fed06f8c13.patch";
-      hash = "sha256-/cOKzqhUrKMXcwxRKwdUf7wthrfYkiHy/IQGy9lK0ZM=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     removeReferencesTo
@@ -45,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/libgme/game-music-emu/";
     description = "Collection of video game music file emulators";
