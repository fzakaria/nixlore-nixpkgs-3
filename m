From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsnow: fix build on aarch64-linux and darwin
Date: Mon, 14 Dec 2026 16:22:16 +0000
Message-ID: <602377.patch.13b1589102e5@nixpkgs.nixlore.dev>
In-Reply-To: <602377@nixpkgs.nixlore.dev>
References: <602377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602377/commits/13b1589102e56c3b172fdc7ec9eba9ac7459981d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xs/xsnow/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index ca468160b865..1642ab04f35a 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchurl,
   pkg-config,
   libxml2,
@@ -10,6 +11,9 @@
   libxtst,
   libxpm,
   libx11,
+  libxext,
+  libxinerama,
+  xorgproto,
   libxkbcommon,
   gsl,
 }:
@@ -22,9 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-f8X21xtdN6qbiDAeZJzNW73yJrQi/6dkHz4vbInwCiE=";
   };
 
+  # configure's AX_PROG_CC_FOR_BUILD otherwise picks an unwrapped
+  # <system>-gcc on aarch64-linux that cannot link
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
     pkg-config
-    wrapGAppsHook3
+    # The default gtk3 on darwin has no X11 backend
+    (wrapGAppsHook3.override { gtk3 = gtk3-x11; })
   ];
   buildInputs = [
     gtk3-x11
@@ -32,19 +41,22 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     gsl
     libx11
+    libxext
+    libxinerama
     libxpm
     libxt
     libxtst
+    xorgproto
   ];
 
+  # The bundled xdo.c sets _XOPEN_SOURCE, which hides strdup on darwin
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
+
   makeFlags = [ "gamesdir=$(out)/bin" ];
 
   enableParallelBuilding = true;
 
   meta = {
-    # last successful hydra build on darwin and aarch64-linux were in 2024
-    broken =
-      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "X-windows application that will let it snow on the root, in between and on windows";
     mainProgram = "xsnow";
     homepage = "https://ratrabbit.nl/ratrabbit/xsnow/";
