From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] icedtea-web: use glib build input instead of gtk2
Date: Sat, 10 Aug 2019 15:59:49 +0000
Message-ID: <66444.patch.eb01d7a41f99@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444/commits/eb01d7a41f9917ca38db2f684fc1d12a36a48472
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk2 is not needed any more
---
 pkgs/development/compilers/icedtea-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/icedtea-web/default.nix b/pkgs/development/compilers/icedtea-web/default.nix
index 6ecbc14646ae..1ac5aca15704 100644
--- a/pkgs/development/compilers/icedtea-web/default.nix
+++ b/pkgs/development/compilers/icedtea-web/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, jdk, gtk2, xulrunner, zip, pkgconfig, perl, npapi_sdk, bash, bc, git }:
+{ stdenv, fetchurl, jdk, glib, xulrunner, zip, pkgconfig, perl, npapi_sdk, bash, bc, git }:
 let
 
 cveFixes = fetchurl {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig bc perl ];
-  buildInputs = [ gtk2 xulrunner zip npapi_sdk ];
+  buildInputs = [ glib xulrunner zip npapi_sdk ];
 
   postPatch = ''
     # The patch includes binary blobs for tests so we must use `git apply`
