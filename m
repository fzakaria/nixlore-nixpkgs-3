From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/71] ocamlPackages.findlib: enable strictDeps, enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:05:06 +0000
Message-ID: <605990.patch.f36d240bc30d@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/f36d240bc30d69fe061c609919d4f30cf9973fcd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140506.qExMqtr4ibaHrfy4zxCWJ3CEEvHeSHMsQtwhPAk0nBY@z>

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
