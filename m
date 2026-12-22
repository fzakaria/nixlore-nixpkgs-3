From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/71] ocamlPackages.otfm: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:42 +0000
Message-ID: <605990.patch.ef72b83bd4dc@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/ef72b83bd4dc4999945edb3dd28eefd73fa2b9d6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140442.mOx-OmI_AWb0iPDHuZ54YCHgDEyoU09vBHpO6ai603E@z>

---
 pkgs/development/ocaml-modules/otfm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/otfm/default.nix b/pkgs/development/ocaml-modules/otfm/default.nix
index ee9a4f5f765b..69385f803484 100644
--- a/pkgs/development/ocaml-modules/otfm/default.nix
+++ b/pkgs/development/ocaml-modules/otfm/default.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OpenType font decoder for OCaml";
     longDescription = ''
