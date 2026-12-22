From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/71] ocamlPackages.elina: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:17 +0000
Message-ID: <605990.patch.a793a73153ef@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/a793a73153ef3016590fe59d66b65be78882b19f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/elina/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/elina/default.nix b/pkgs/development/ocaml-modules/elina/default.nix
index ebcc0d2f4358..6a2f2d6513fc 100644
--- a/pkgs/development/ocaml-modules/elina/default.nix
+++ b/pkgs/development/ocaml-modules/elina/default.nix
@@ -12,11 +12,11 @@
   apron,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.1";
   pname = "ocaml${ocaml.version}-elina";
   src = fetchurl {
-    url = "https://files.sri.inf.ethz.ch/elina-${version}.tar.gz";
+    url = "https://files.sri.inf.ethz.ch/elina-${finalAttrs.version}.tar.gz";
     hash = "sha256-TPtwB0LWrUAfjjYXgRUGexpMYqLQ0E78Qd0HPPX01ds=";
   };
 
@@ -50,6 +50,8 @@ stdenv.mkDerivation rec {
 
   env.CFLAGS = "-Wno-error=incompatible-pointer-types";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "ETH LIbrary for Numerical Analysis";
     homepage = "https://elina.ethz.ch/";
@@ -57,4 +59,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.vbgl ];
     platforms = lib.intersectLists ocaml.meta.platforms lib.platforms.x86;
   };
-}
+})
