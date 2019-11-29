From: "ahiaao" <ahiaao@waifu.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.nocrypto: Fixed crashes caused by build nondeterminism
Date: Fri, 29 Nov 2019 21:48:55 +0000
Message-ID: <74689.patch.7b8e7f11752c@nixpkgs.nixlore.dev>
In-Reply-To: <74689@nixpkgs.nixlore.dev>
References: <74689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74689/commits/7b8e7f11752cb05045fe97561c0a9dd800a56a75
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/nocrypto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/nocrypto/default.nix b/pkgs/development/ocaml-modules/nocrypto/default.nix
index 06a87c072b4a..bef5e7aee041 100644
--- a/pkgs/development/ocaml-modules/nocrypto/default.nix
+++ b/pkgs/development/ocaml-modules/nocrypto/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib ocamlbuild topkg cpuid ocb-stubblr ];
   propagatedBuildInputs = [ cstruct ppx_deriving ppx_sexp_conv sexplib zarith ] ++ optional withLwt cstruct-lwt;
 
-  buildPhase = "${topkg.buildPhase} --with-lwt ${boolToString withLwt}";
+  buildPhase = "${topkg.buildPhase} --accelerate false --with-lwt ${boolToString withLwt}";
   inherit (topkg) installPhase;
 
   meta = {
