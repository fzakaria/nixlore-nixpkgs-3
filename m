From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] ocamlPackages.vg: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:41 +0000
Message-ID: <604836.patch.e6cb1580b818@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/e6cb1580b81854ddb507b768a77792eb75d43b1a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225241.Kryy4xn9arji0vj_PIL-Xfx0SqevIFyy_1LKrwW2inI@z>

---
 pkgs/development/ocaml-modules/vg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/vg/default.nix b/pkgs/development/ocaml-modules/vg/default.nix
index 508e4055200f..baf9ab8ce63e 100644
--- a/pkgs/development/ocaml-modules/vg/default.nix
+++ b/pkgs/development/ocaml-modules/vg/default.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Declarative 2D vector graphics for OCaml";
     longDescription = ''
