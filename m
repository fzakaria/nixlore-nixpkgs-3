From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.eqaf: enable tests
Date: Thu, 21 May 2020 01:43:27 +0000
Message-ID: <88475.patch.8113b8792e00@nixpkgs.nixlore.dev>
In-Reply-To: <88475@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475/commits/8113b8792e00a3417d1a287f05d03259a46abe3d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eqaf/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/eqaf/default.nix b/pkgs/development/ocaml-modules/eqaf/default.nix
index d86dc01dcb71..a0f7d0f92bcd 100644
--- a/pkgs/development/ocaml-modules/eqaf/default.nix
+++ b/pkgs/development/ocaml-modules/eqaf/default.nix
@@ -1,4 +1,5 @@
-{ lib, fetchurl, buildDunePackage, cstruct, bigarray-compat }:
+{ lib, fetchurl, buildDunePackage, cstruct, bigarray-compat
+, alcotest, crowbar, base64 }:
 
 buildDunePackage rec {
   minimumOCamlVersion = "4.03";
@@ -11,6 +12,8 @@ buildDunePackage rec {
   };
 
   propagatedBuildInputs = [ cstruct bigarray-compat ];
+  checkInputs = [ crowbar alcotest base64 ];
+  doCheck = true;
 
   meta = {
     description = "Constant time equal function to avoid timing attacks in OCaml";
