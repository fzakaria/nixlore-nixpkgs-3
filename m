From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/71] ocamlPackages.z3: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:59 +0000
Message-ID: <605990.patch.a1443bf9f751@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/a1443bf9f75158a3d4231d75974e313b9bca784b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140459.9uz5vq4U8su7eqibD1yqMKOzMLjyIIjH5o4tDtKo_FM@z>

---
 pkgs/development/ocaml-modules/z3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/z3/default.nix b/pkgs/development/ocaml-modules/z3/default.nix
index e0643d5e5e56..55cbedddaaed 100644
--- a/pkgs/development/ocaml-modules/z3/default.nix
+++ b/pkgs/development/ocaml-modules/z3/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   meta = z3.meta // {
     description = "Z3 Theorem Prover (OCaml API)";
