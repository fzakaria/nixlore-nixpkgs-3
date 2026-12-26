From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] hedgewars: remove obsolete NIX_LDFLAGS
Date: Sat, 26 Dec 2026 13:29:27 +0000
Message-ID: <607636.patch.6f1381942d61@nixpkgs.nixlore.dev>
In-Reply-To: <607636@nixpkgs.nixlore.dev>
References: <607636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607636/commits/6f1381942d61b490f0d4f88715bf5ead04cf1521
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hedgewars/package.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 6533e918da65..3eefddbefe80 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -15,8 +15,6 @@
   lua5_1,
   SDL2,
   SDL2_mixer,
-  zlib,
-  libpng,
   libGL,
   libGLU,
   physfs,
@@ -34,12 +32,12 @@ let
       entropy
       hslogger
       network
-      pkgs.zlib
       random
       regex-tdfa
       sandi
       utf8-string
       vector
+      zlib
     ]
   );
 in
@@ -89,20 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DNOSERVER=${if withServer then "OFF" else "ON"}"
   ];
 
-  env.NIX_LDFLAGS = lib.concatMapStringsSep " " (e: "-rpath ${e}/lib") [
-    SDL2.out
-    SDL2_image
-    SDL2_mixer
-    SDL2_net
-    SDL2_ttf
-    libGL
-    libGLU
-    libpng.out
-    lua5_1
-    physfs
-    zlib.out
-  ];
-
   qtWrapperArgs = [
     "--prefix"
     "LD_LIBRARY_PATH"
