From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/71] ocamlPackages.dypgen: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:16 +0000
Message-ID: <605990.patch.4bbade3180e5@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/4bbade3180e5b3f81ce6b31b84611d7b81302d54
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140416.gp8pLlk-ohY2IEPUFSB_ROGw03EA8B0o8Wd8JPOAC9w@z>

---
 pkgs/development/ocaml-modules/dypgen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/dypgen/default.nix b/pkgs/development/ocaml-modules/dypgen/default.nix
index 63c39e8d21c6..f25fb0bd5f15 100644
--- a/pkgs/development/ocaml-modules/dypgen/default.nix
+++ b/pkgs/development/ocaml-modules/dypgen/default.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation {
     "DYPGENLIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://dypgen.free.fr";
     description = "Dypgen GLR self extensible parser generator";
