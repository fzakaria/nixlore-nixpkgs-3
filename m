From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] ocaml-markup: fix name and license
Date: Mon, 30 May 2016 16:09:50 +0000
Message-ID: <15833.patch.71888e7973a9@nixpkgs.nixlore.dev>
In-Reply-To: <15833@nixpkgs.nixlore.dev>
References: <15833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15833/commits/71888e7973a967bdfdfd41cdc1632e8b659752cd
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/markup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/markup/default.nix b/pkgs/development/ocaml-modules/markup/default.nix
index ed285dc58523..d4a38d9bd9e4 100644
--- a/pkgs/development/ocaml-modules/markup/default.nix
+++ b/pkgs/development/ocaml-modules/markup/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, ocaml, findlib, uutf, lwt }:
 
 stdenv.mkDerivation rec {
-  pname = "markup";
+  pname = "ocaml-markup";
   version = "0.7.2";
   name = "${pname}-${version}";
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/aantron/markup.ml/;
     description = "A pair of best-effort parsers implementing the HTML5 and XML specifications";
-    license = licenses.bsd3;
+    license = licenses.bsd2;
     platforms = ocaml.meta.platforms or [];
     maintainers = with maintainers; [
       gal_bolle
