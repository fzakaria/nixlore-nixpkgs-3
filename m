From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_ocamlPackages.ppx=5Fderiving:_6.1.1_=E2=86=92_6.2.0?=
Date: Mon, 14 Dec 2026 20:31:24 +0000
Message-ID: <602474.patch.0a52ff322b5d@nixpkgs.nixlore.dev>
In-Reply-To: <602474@nixpkgs.nixlore.dev>
References: <602474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602474/commits/0a52ff322b5df19c9339ed381db2a566fddb3510
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_deriving/default.nix          | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
index c00f99dc84d5..c3f11d24cdf8 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchurl,
   buildDunePackage,
-  ocaml,
   findlib,
   cppo,
   ppxlib,
@@ -13,7 +12,7 @@
   ocaml-migrate-parsetree,
   version ?
     if lib.versionAtLeast ppxlib.version "0.36" then
-      "6.1.1"
+      "6.2.0"
     else if lib.versionAtLeast ppxlib.version "0.32" then
       "6.0.3"
     else if lib.versionAtLeast ppxlib.version "0.20" then
@@ -27,7 +26,7 @@
 let
   hash =
     {
-      "6.1.1" = "sha256-yR0epeFeaSii+JR9vRNbn3ZcwOLXK+JxQnmBr801DCQ=";
+      "6.2.0" = "sha256-k/1I1axSuw0O2o1PtwN4CL5X2vxZgdtOZi65FscN+bE=";
       "6.0.3" = "sha256-N0qpezLF4BwJqXgQpIv6IYwhO1tknkRSEBRVrBnJSm0=";
       "5.2.1" = "sha256:11h75dsbv3rs03pl67hdd3lbim7wjzh257ij9c75fcknbfr5ysz9";
       "5.1" = "sha256:1i64fd7qrfzbam5hfbl01r0sx4iihsahcwqj13smmrjlnwi3nkxh";
@@ -41,14 +40,10 @@ buildDunePackage (finalAttrs: {
   inherit version;
 
   src = fetchurl {
-    url = "https://github.com/ocaml-ppx/ppx_deriving/releases/download/v${finalAttrs.version}/ppx_deriving-${lib.optionalString (lib.versionOlder version "6.0") "v"}${finalAttrs.version}.${
-      if lib.versionAtLeast version "6.1.1" then "tar.gz" else "tbz"
-    }";
+    url = "https://github.com/ocaml-ppx/ppx_deriving/releases/download/${lib.optionalString (lib.versionOlder version "6.2") "v"}${finalAttrs.version}/ppx_deriving-${lib.optionalString (lib.versionOlder version "6.0") "v"}${finalAttrs.version}.tbz";
     inherit hash;
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = [ cppo ];
   buildInputs = [
     findlib
@@ -61,7 +56,7 @@ buildDunePackage (finalAttrs: {
     ]
     ++ lib.optional (lib.versionOlder version "6.0") result;
 
-  doCheck = lib.versionAtLeast ocaml.version "4.08";
+  doCheck = true;
   checkInputs = [
     (if lib.versionAtLeast version "5.2" then ounit2 else ounit)
   ];
