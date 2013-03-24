From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wxGTK: remove reference to mesa_noglu
Date: Sun, 24 Mar 2013 11:54:58 +0000
Message-ID: <405.patch.33798a9a087a@nixpkgs.nixlore.dev>
In-Reply-To: <405@nixpkgs.nixlore.dev>
References: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405/commits/33798a9a087ac0fa82200a36793368f4bd0ae373
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer needed since unifying mesa(noglu) and glu in a mesa buildEnv.
---
 pkgs/development/libraries/wxGTK-2.8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/wxGTK-2.8/default.nix b/pkgs/development/libraries/wxGTK-2.8/default.nix
index a73638dc478a..e11de87415d0 100644
--- a/pkgs/development/libraries/wxGTK-2.8/default.nix
+++ b/pkgs/development/libraries/wxGTK-2.8/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     "${libXinerama}/include ${libSM}/include ${libXxf86vm}/include";
   SEARCH_LIB =
     "${libXinerama}/lib ${libSM}/lib ${libXxf86vm}/lib "
-    + optionalString withMesa "${mesa.mesa_noglu}/lib ${mesa}/lib ";
+    + optionalString withMesa "${mesa}/lib ";
 
   # Work around a bug in configure.
   NIX_CFLAGS_COMPILE = "-DHAVE_X11_XLIB_H=1";
