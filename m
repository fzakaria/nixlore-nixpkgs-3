From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] ocamlPackages.topkg: enable structuredAttrs, use finalAttrs
Date: Sat, 19 Dec 2026 22:52:37 +0000
Message-ID: <604836.patch.fb8ce4efc5d3@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/fb8ce4efc5d35a7b2a406f8e792b0b4dced23560
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225237.GU7_Ysy_uOJz-Y6H4r3X9VpvMHpnMdwsjyCsjcAnMnY@z>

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
