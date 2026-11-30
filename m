From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ijs: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:53:46 +0000
Message-ID: <595715.patch.34964d71e442@nixpkgs.nixlore.dev>
In-Reply-To: <595715@nixpkgs.nixlore.dev>
References: <595715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595715/commits/34964d71e442a78718aa99da0caa50c250125e7d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ij/ijs/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ij/ijs/package.nix b/pkgs/by-name/ij/ijs/package.nix
index 9cdd6324c3d4..1427fca36dcd 100644
--- a/pkgs/by-name/ij/ijs/package.nix
+++ b/pkgs/by-name/ij/ijs/package.nix
@@ -3,11 +3,15 @@
   stdenv,
   autoreconfHook,
   ghostscript,
+  testers,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ijs";
-  inherit (ghostscript) version src;
+  version = "0.35";
+
+  # ijs is distributed inside the ghostscript source tree, but has its own version.
+  inherit (ghostscript) src;
 
   postPatch = "cd ijs";
 
@@ -17,6 +21,11 @@ stdenv.mkDerivation {
 
   configureFlags = [ "--enable-shared" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "https://www.openprinting.org/download/ijs/";
     description = "Raster printer driver architecture";
@@ -25,5 +34,6 @@ stdenv.mkDerivation {
 
     platforms = lib.platforms.all;
     maintainers = [ ];
+    pkgConfigModules = [ "ijs" ];
   };
-}
+})
