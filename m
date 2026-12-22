From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/71] ocamlPackages.ocplib-simplex_0_4: enable structuredAttrs, strictDeps
Date: Tue, 22 Dec 2026 14:04:40 +0000
Message-ID: <605990.patch.c22b2fd4a45c@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/c22b2fd4a45cc976d04f997b76fa08f0fd44755f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140440.qQ1gPhkSeioa9ZqNgaJqw__N6szTGlTN00DMco9GErA@z>

---
 pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix b/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix
index 68abe2db8e9b..97fa46845fb4 100644
--- a/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix
+++ b/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     findlib
   ];
 
+  strictDeps = true;
+
   preInstall = ''
     mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/
   '';
@@ -32,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/lib/${finalAttrs.pname} $out/lib/ocaml/${ocaml.version}/site-lib
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml library implementing a simplex algorithm, in a functional style, for solving systems of linear inequalities";
     homepage = "https://github.com/OCamlPro/ocplib-simplex";
