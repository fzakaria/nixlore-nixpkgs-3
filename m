From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/71] ocamlPackages.ocurl: enable structuredAttrs, use finalAttrs, remove meta.broken
Date: Tue, 22 Dec 2026 14:04:41 +0000
Message-ID: <605990.patch.c757ff228876@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/c757ff228876b4e604eaf31410e85496985845a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocurl/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocurl/default.nix b/pkgs/development/ocaml-modules/ocurl/default.nix
index 7647ea47eca9..2ced23648c72 100644
--- a/pkgs/development/ocaml-modules/ocurl/default.nix
+++ b/pkgs/development/ocaml-modules/ocurl/default.nix
@@ -10,12 +10,12 @@
   lwt_ppx,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocurl";
   version = "0.9.2";
 
   src = fetchurl {
-    url = "https://github.com/ygrek/ocurl/releases/download/${version}/ocurl-${version}.tar.gz";
+    url = "https://github.com/ygrek/ocurl/releases/download/${finalAttrs.version}/ocurl-${finalAttrs.version}.tar.gz";
     hash = "sha256-4DWXGMh02s1VwLWW5d7h0jtMOUubWmBPGm1hghfWd2M=";
   };
 
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   createFindlibDestdir = true;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml bindings to libcurl (deprecated)";
     license = lib.licenses.mit;
@@ -42,6 +45,5 @@ stdenv.mkDerivation rec {
       bennofs
     ];
     platforms = ocaml.meta.platforms or [ ];
-    broken = lib.versionOlder ocaml.version "4.04";
   };
-}
+})
