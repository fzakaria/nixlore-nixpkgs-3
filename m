From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/71] ocamlPackages.camlzip: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:12 +0000
Message-ID: <605990.patch.1dbdaabc0af9@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/1dbdaabc0af9c07f4addd7031daa9d46ba035ee0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlzip/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/camlzip/default.nix b/pkgs/development/ocaml-modules/camlzip/default.nix
index 69f7f0c7b452..8f340f3e8a9a 100644
--- a/pkgs/development/ocaml-modules/camlzip/default.nix
+++ b/pkgs/development/ocaml-modules/camlzip/default.nix
@@ -82,6 +82,8 @@ stdenv.mkDerivation {
     ln -s $out/lib/ocaml/${ocaml.version}/site-lib/{,caml}zip
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://cristal.inria.fr/~xleroy/software.html#camlzip";
     description = "Library for handling ZIP and GZIP files in OCaml";
