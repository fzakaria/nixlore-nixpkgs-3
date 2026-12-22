From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/71] ocamlPackages.astring: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:09 +0000
Message-ID: <605990.patch.7b5811a5b869@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/7b5811a5b869171af02caa864e7c65d303298818
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140409.3Ra--MYTfxiug244Bnv1WtUr3OSXgDoBxFZF1R8Whsc@z>

---
 pkgs/development/ocaml-modules/astring/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/astring/default.nix b/pkgs/development/ocaml-modules/astring/default.nix
index 3f4b19123337..8deb3fb58f7d 100644
--- a/pkgs/development/ocaml-modules/astring/default.nix
+++ b/pkgs/development/ocaml-modules/astring/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://erratique.ch/software/astring";
     description = "Alternative String module for OCaml";
