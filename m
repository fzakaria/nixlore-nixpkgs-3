From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/71] ocamlPackages.topkg: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:05:16 +0000
Message-ID: <605990.patch.febb1f44ff4e@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/febb1f44ff4e9b020116bc5157d79b96ec9cb807
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/topkg/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
index 36967a0bb1b8..5da7350fd4b4 100644
--- a/pkgs/development/ocaml-modules/topkg/default.nix
+++ b/pkgs/development/ocaml-modules/topkg/default.nix
@@ -45,12 +45,12 @@ let
   run = "ocaml -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib/ pkg/pkg.ml";
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-topkg";
   inherit (param) version;
 
   src = fetchurl {
-    url = "https://erratique.ch/software/topkg/releases/topkg-${version}.tbz";
+    url = "https://erratique.ch/software/topkg/releases/topkg-${finalAttrs.version}.tbz";
     inherit (param) hash;
   };
 
@@ -69,6 +69,8 @@ stdenv.mkDerivation rec {
 
   passthru = { inherit run; };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://erratique.ch/software/topkg";
     license = lib.licenses.isc;
@@ -76,4 +78,4 @@ stdenv.mkDerivation rec {
     description = "Packager for distributing OCaml software";
     inherit (ocaml.meta) platforms;
   };
-}
+})
