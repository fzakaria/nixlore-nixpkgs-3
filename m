From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/71] ocamlPackages.cmdliner*: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:14 +0000
Message-ID: <605990.patch.7fd9d319144a@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/7fd9d319144a8e2912544988e1c0895f3d6fb3e1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140414.v0euI8vw5-LTgFtZJqHfnV7yxY8HjCepo02hqwmlZK4@z>

---
 pkgs/development/ocaml-modules/cmdliner/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
index fe17d9d50d5f..f60797cabd4b 100644
--- a/pkgs/development/ocaml-modules/cmdliner/default.nix
+++ b/pkgs/development/ocaml-modules/cmdliner/default.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation {
     mv $out/lib/ocaml/${ocaml.version}/site-lib/cmdliner/{opam,cmdliner.opam}
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://erratique.ch/software/cmdliner";
     description = "OCaml module for the declarative definition of command line interfaces";
