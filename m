From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] camlp4: make version 4.02.1 available
Date: Mon, 03 Nov 2014 14:44:03 +0000
Message-ID: <4806.patch.84fad67351f1@nixpkgs.nixlore.dev>
In-Reply-To: <4806@nixpkgs.nixlore.dev>
References: <4806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4806/commits/84fad67351f15ccecd9e0d4514929fbf8b2f276f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/camlp4/default.nix            | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp4/default.nix b/pkgs/development/tools/ocaml/camlp4/default.nix
index bd2466c8854a..d670a2a45b95 100644
--- a/pkgs/development/tools/ocaml/camlp4/default.nix
+++ b/pkgs/development/tools/ocaml/camlp4/default.nix
@@ -2,15 +2,23 @@
 let
   ocaml_version = (stdenv.lib.getVersion ocaml);
 in
-
-assert stdenv.lib.versionAtLeast ocaml_version "4.02";
-
 stdenv.mkDerivation {
   name = "camlp4-4.02.0+1";
-  src = fetchurl {
-    url = https://github.com/ocaml/camlp4/archive/4.02.0+1.tar.gz;
-    sha256 = "0055f4jiz82rgn581xhq3mr4qgq2qgdxqppmp8i2x1xnsim4h9pn";
-  };
+
+  src =
+    if ocaml_version == "4.02.0" then
+      fetchurl {
+        url = https://github.com/ocaml/camlp4/archive/4.02.0+1.tar.gz;
+        sha256 = "0055f4jiz82rgn581xhq3mr4qgq2qgdxqppmp8i2x1xnsim4h9pn";
+      }
+    else
+    if ocaml_version == "4.02.1" then
+      fetchurl {
+        url = https://github.com/ocaml/camlp4/archive/4.02.1+1.tar.gz;
+        sha256 = "1lk2dyh9yq3xvviihkm4z4j2cqh6ix3blfqkp9bsfq1rb83jrv06";
+      }
+    else
+    throw "no camlp4 expression for ${ocaml.name}";
 
   buildInputs = [ which ocaml ];
 
@@ -33,7 +41,6 @@ stdenv.mkDerivation {
       "Filename.concat \"$out/lib/ocaml/${ocaml_version}/site-lib\""
   '';
 
-
   makePhase = "make all";
 
   installTargets = "install install-META";
@@ -41,6 +48,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "A software system for writing extensible parsers for programming languages";
     homepage = https://github.com/ocaml/camlp4;
+    maintainers = with maintainers; [ emery ];
     platforms = ocaml.meta.platforms;
   };
 }
