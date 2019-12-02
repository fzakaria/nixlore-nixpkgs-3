From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Cleanup
Date: Mon, 02 Dec 2019 06:05:13 +0000
Message-ID: <74818.patch.dab24b6e3d44@nixpkgs.nixlore.dev>
In-Reply-To: <74818@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818/commits/dab24b6e3d44e111e861d9aa150cf4d481705fd1
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/irmin/1.4.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/irmin/1.4.nix b/pkgs/development/ocaml-modules/irmin/1.4.nix
index 8c23e93b96ad..da1cc1e4f2b8 100644
--- a/pkgs/development/ocaml-modules/irmin/1.4.nix
+++ b/pkgs/development/ocaml-modules/irmin/1.4.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, buildDunePackage, ocaml
+{ lib, fetchFromGitHub, buildDunePackage, ocaml
 , astring, cstruct, fmt, hex, jsonm, logs, ocaml_lwt, ocamlgraph, uri
 }:
 
@@ -19,11 +19,10 @@ buildDunePackage rec {
 
   doCheck = true;
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = https://github.com/mirage/irmin;
     description = "Irmin, a distributed database that follows the same design principles as Git";
     license = licenses.isc;
-    inherit (ocaml.meta) platforms;
     maintainers = [ maintainers.alexfmpe ];
   };
 }
