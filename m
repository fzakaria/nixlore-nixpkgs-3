From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/71] ocamlPackages.bos: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:10 +0000
Message-ID: <605990.patch.a1df633bd418@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/a1df633bd41838175edaa319b5387ec072a212c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140410.knFP4CDRZYr0iSyMpWvBCGbTqYjLvuuhA-gVxQbFYU0@z>

---
 pkgs/development/ocaml-modules/bos/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/bos/default.nix b/pkgs/development/ocaml-modules/bos/default.nix
index 491408108f5d..bfc173f79235 100644
--- a/pkgs/development/ocaml-modules/bos/default.nix
+++ b/pkgs/development/ocaml-modules/bos/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Basic OS interaction for OCaml";
     homepage = "https://erratique.ch/software/bos";
