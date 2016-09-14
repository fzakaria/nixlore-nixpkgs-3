From: "Matthew Maurer" <matthew.r.maurer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] FrontC: stdenv -> lib
Date: Wed, 14 Sep 2016 05:54:15 +0000
Message-ID: <18575.patch.d6e4be7a7b61@nixpkgs.nixlore.dev>
In-Reply-To: <18575@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575/commits/d6e4be7a7b61ed1d499b1d467927b9cffb529b39
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/frontc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frontc/default.nix b/pkgs/development/ocaml-modules/frontc/default.nix
index 71612c565854..ecf1ddc8fbae 100644
--- a/pkgs/development/ocaml-modules/frontc/default.nix
+++ b/pkgs/development/ocaml-modules/frontc/default.nix
@@ -1,4 +1,4 @@
-{stdenv, buildOcaml, fetchurl}:
+{lib, buildOcaml, fetchurl}:
 
 buildOcaml rec {
   name = "FrontC";
@@ -9,7 +9,7 @@ buildOcaml rec {
     sha256 = "16dz153s92dgbw1rrfwbhscy73did87kfmjwyh3qpvs748h1sc4g";
   };
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = https://www.irit.fr/recherches/ARCHI/MARCH/rubrique.php3?id_rubrique=61;
     description = "C Parsing Library";
     license = licenses.lgpl21;
