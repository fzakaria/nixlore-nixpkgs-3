From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/71] ocamlPackages.ocb-stubblr: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:38 +0000
Message-ID: <605990.patch.606fbf9ef54e@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/606fbf9ef54e188203c902dd0cc99449dd09c480
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140438.DyV1LIayEUw0hEo-9FVnBdawP8P6tWHTjqgZQeEb6Ac@z>

---
 pkgs/development/ocaml-modules/ocb-stubblr/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocb-stubblr/default.nix b/pkgs/development/ocaml-modules/ocb-stubblr/default.nix
index 3ca59f130788..a62c8249ccf5 100644
--- a/pkgs/development/ocaml-modules/ocb-stubblr/default.nix
+++ b/pkgs/development/ocaml-modules/ocb-stubblr/default.nix
@@ -9,12 +9,12 @@
   astring,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-ocb-stubblr";
   version = "0.1.1";
 
   src = fetchzip {
-    url = "https://github.com/pqwy/ocb-stubblr/releases/download/v${version}/ocb-stubblr-${version}.tbz";
+    url = "https://github.com/pqwy/ocb-stubblr/releases/download/v${finalAttrs.version}/ocb-stubblr-${finalAttrs.version}.tbz";
     name = "src.tar.bz";
     hash = "sha256-Zd9a2EFT5j944xCFmWD4Td21VB7uGHZoNE4yvgfI9y0=";
   };
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCamlbuild plugin for C stubs";
     homepage = "https://github.com/pqwy/ocb-stubblr";
@@ -45,4 +47,4 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
