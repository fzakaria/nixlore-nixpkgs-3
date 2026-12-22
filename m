From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/71] ocamlPackages.brr: enable strictDeps, structuredAttrs
Date: Tue, 22 Dec 2026 14:05:10 +0000
Message-ID: <605990.patch.8db96199e898@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/8db96199e8986c8b2daab0e92cbd95208bde3b31
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140510.D6hHkjzMEDm6VtxPFCj4X4wGXG-LX_OfYvPKG0zArUM@z>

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
