From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] ocamlPackages.findlib: enable strictDeps, enable structuredAttrs, use finalAttrs
Date: Sat, 19 Dec 2026 22:52:30 +0000
Message-ID: <604836.patch.09f622c7f3d2@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/09f622c7f3d23cdaca5173b9ef31a45d3c07c758
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225230.WhZUY0QjiIeqmbL3-e6wd-hYi1-l4gaWKvkmPXWAi_k@z>

---
 pkgs/development/tools/ocaml/findlib/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index b7888b3d4b29..80918c580598 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -7,18 +7,20 @@
   writeText,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-findlib";
   version = "1.9.8";
 
   src = fetchurl {
-    url = "https://download.camlcity.org/download/findlib-${version}.tar.gz";
+    url = "https://download.camlcity.org/download/findlib-${finalAttrs.version}.tar.gz";
     hash = "sha256-ZiyRD3dOn+46GcTgV/OAWBqy/E7lLaR2EwSsnDG4hp0=";
   };
 
   nativeBuildInputs = [ ocaml ];
   buildInputs = lib.optional (lib.versionOlder ocaml.version "4.07") ncurses;
 
+  strictDeps = true;
+
   patches = [
     ./ldconf.patch
     ./install_topfind.patch
@@ -86,6 +88,8 @@ stdenv.mkDerivation rec {
     fi
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "O'Caml library manager";
     homepage = "http://projects.camlcity.org/projects/findlib.html";
@@ -94,4 +98,4 @@ stdenv.mkDerivation rec {
     mainProgram = "ocamlfind";
     platforms = ocaml.meta.platforms or [ ];
   };
-}
+})
