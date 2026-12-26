From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] hedgewars: remove obsolete qtWrapperArgs
Date: Sat, 26 Dec 2026 13:29:28 +0000
Message-ID: <607636.patch.c0cb310328c8@nixpkgs.nixlore.dev>
In-Reply-To: <607636@nixpkgs.nixlore.dev>
References: <607636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607636/commits/c0cb310328c88ae151ebe6077e02fb0f97e9744f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs without them just fine.
---
 pkgs/by-name/he/hedgewars/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 3eefddbefe80..61f00c5dee5d 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -15,8 +15,6 @@
   lua5_1,
   SDL2,
   SDL2_mixer,
-  libGL,
-  libGLU,
   physfs,
   qt5,
   withServer ? true,
@@ -87,18 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DNOSERVER=${if withServer then "OFF" else "ON"}"
   ];
 
-  qtWrapperArgs = [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [
-      libGL
-      libGLU
-      libglut
-      physfs
-    ])
-  ];
-
   meta = {
     description = "Funny turn-based artillery game, featuring fighting hedgehogs";
     homepage = "https://hedgewars.org/";
