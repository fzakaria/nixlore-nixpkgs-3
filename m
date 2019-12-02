From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Use fetchurl directly
Date: Mon, 02 Dec 2019 06:05:14 +0000
Message-ID: <74818.patch.ea0a87584e49@nixpkgs.nixlore.dev>
In-Reply-To: <74818@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818/commits/ea0a87584e49c75b5839f7587f3899eeaa37276d
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/irmin/1.4.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/irmin/1.4.nix b/pkgs/development/ocaml-modules/irmin/1.4.nix
index da1cc1e4f2b8..878160f4b0aa 100644
--- a/pkgs/development/ocaml-modules/irmin/1.4.nix
+++ b/pkgs/development/ocaml-modules/irmin/1.4.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildDunePackage, ocaml
+{ lib, fetchurl, buildDunePackage, ocaml
 , astring, cstruct, fmt, hex, jsonm, logs, ocaml_lwt, ocamlgraph, uri
 }:
 
@@ -8,11 +8,9 @@ buildDunePackage rec {
 
   minimumOCamlVersion = "4.03";
 
-  src = fetchFromGitHub {
-    owner = "mirage";
-    repo = pname;
-    rev = version;
-    sha256 = "0f272h9d0hs0wn5m30348wx7vz7524yk40wx5lx895vv3r3p7q7c";
+  src = fetchurl {
+    url = "https://github.com/mirage/${pname}/releases/download/${version}/${pname}-${version}.tbz";
+    sha256 = "019di4cz0z65knl232rnwj26npnc1mqh8j71xbf0mav6x350g1w5";
   };
 
   propagatedBuildInputs = [ astring cstruct fmt hex jsonm logs ocaml_lwt ocamlgraph uri ];
