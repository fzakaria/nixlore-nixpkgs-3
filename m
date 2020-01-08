From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clean up sqlite3
Date: Wed, 08 Jan 2020 03:45:21 +0000
Message-ID: <77295.patch.d24ba19772ec@nixpkgs.nixlore.dev>
In-Reply-To: <77295@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295/commits/d24ba19772ec880bae049bc032092e0d68092a0a
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/sqlite3/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/sqlite3/default.nix b/pkgs/development/ocaml-modules/sqlite3/default.nix
index a92ac4f7192d..b197706f955c 100644
--- a/pkgs/development/ocaml-modules/sqlite3/default.nix
+++ b/pkgs/development/ocaml-modules/sqlite3/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, sqlite, ocaml, pkgconfig, dune-configurator, buildDune2Package }:
+{ lib, fetchurl, sqlite, pkgconfig, buildDunePackage }:
 
-buildDune2Package rec {
+buildDunePackage rec {
   pname = "sqlite3";
   version = "5.0.1";
 
@@ -10,13 +10,12 @@ buildDune2Package rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ dune-configurator ocaml sqlite ];
+  buildInputs = [ sqlite ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = http://mmottl.github.io/sqlite3-ocaml/;
     description = "OCaml bindings to the SQLite 3 database access library";
     license = licenses.mit;
-    platforms = ocaml.meta.platforms or [];
     maintainers = with maintainers; [
       maggesi vbgl
     ];
