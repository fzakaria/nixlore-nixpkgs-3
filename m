From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] ocamlPackages.brr: enable strictDeps, structuredAttrs
Date: Sat, 19 Dec 2026 22:52:15 +0000
Message-ID: <604836.patch.6c972595b172@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/6c972595b17241e27500c33ac4ac48a714e43c3b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225215.FpurQUYansYwUf3-UCJlsAXFjtHIF3DpkvLv3WCgxv8@z>

---
 pkgs/development/ocaml-modules/brr/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/brr/default.nix b/pkgs/development/ocaml-modules/brr/default.nix
index 21c8a9bd79f9..637578c84b9d 100644
--- a/pkgs/development/ocaml-modules/brr/default.nix
+++ b/pkgs/development/ocaml-modules/brr/default.nix
@@ -17,18 +17,26 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://erratique.ch/software/brr/releases/brr-${finalAttrs.version}.tbz";
     hash = "sha256-hch4Qy3nUjA78U5tPs85zJNKId02SgspFhYXIdKMIOA=";
   };
-  buildInputs = [
+  nativeBuildInputs = [
     ocaml
     findlib
     ocamlbuild
+    js_of_ocaml-compiler
+  ];
+  buildInputs = [
     topkg
   ];
   propagatedBuildInputs = [
     js_of_ocaml-compiler
     js_of_ocaml-toplevel
   ];
+
+  strictDeps = true;
+
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://erratique.ch/software/brr";
     description = "Toolkit for programming browsers in OCaml";
