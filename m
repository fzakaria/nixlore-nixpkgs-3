From: "Matthew Maurer" <matthew.r.maurer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] FrontC: Fix case sensitivity issue
Date: Wed, 14 Sep 2016 05:54:14 +0000
Message-ID: <18575.patch.6b4314c84cff@nixpkgs.nixlore.dev>
In-Reply-To: <18575@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575/commits/6b4314c84cff36b650b0dc4322353809a4002fba
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On OSX, the installation method I used previously would result in an empty
package due to frontc and FrontC being treated as the same. However, linux
still requires me to perform that step specifically because frontc and
FrontC are not the same.

Instead, we now patch the Makefile to ensure it ends up in FrontC to begin
with.
---
 .../ocaml-modules/frontc/default.nix          | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frontc/default.nix b/pkgs/development/ocaml-modules/frontc/default.nix
index 89c6ab32df9c..71612c565854 100644
--- a/pkgs/development/ocaml-modules/frontc/default.nix
+++ b/pkgs/development/ocaml-modules/frontc/default.nix
@@ -1,15 +1,15 @@
-{lib, buildOcaml, fetchurl}:
+{stdenv, buildOcaml, fetchurl}:
 
 buildOcaml rec {
-  name = "Frontc";
+  name = "FrontC";
   version = "3.4";
 
   src = fetchurl {
-    url = "http://www.irit.fr/recherches/ARCHI/MARCH/frontc/${name}-${version}.tgz";
+    url = "http://www.irit.fr/recherches/ARCHI/MARCH/frontc/Frontc-${version}.tgz";
     sha256 = "16dz153s92dgbw1rrfwbhscy73did87kfmjwyh3qpvs748h1sc4g";
   };
 
-  meta = with lib; {
+  meta = with stdenv.lib; {
     homepage = https://www.irit.fr/recherches/ARCHI/MARCH/rubrique.php3?id_rubrique=61;
     description = "C Parsing Library";
     license = licenses.lgpl21;
@@ -21,12 +21,15 @@ buildOcaml rec {
     sha256 = "1flhvwr01crn7d094kby0418s1m4198np85ymjp3b4maz0n7m2mx";
   };
 
-  makeFlags = "PREFIX=$(out) OCAML_SITE=$(OCAMLFIND_DESTDIR)";
+  opam_patch = fetchurl {
+    url = https://raw.githubusercontent.com/ocaml/opam-repository/0f0e610f6499bdf0151e4170411b4f05e4d076d4/packages/FrontC/FrontC.3.4/files/opam.patch;
+    sha256 = "0xf83ixx0mf3mznwpwp2mjflii0njdzikhhfxpnms7vhnnmlfzy5";
+  };
 
-  postInstall  = ''
-     cp ${meta_file} META
-     ocamlfind install FrontC $OCAMLFIND_DESTDIR/frontc/* META
-     rm -rf $OCAMLFIND_DESTDIR/frontc
-  '';
+  patches = [ opam_patch ];
+  patchFlags = "-p4";
+
+  makeFlags = "PREFIX=$(out) OCAML_SITE=$(OCAMLFIND_DESTDIR)";
 
+  postInstall = "cp ${meta_file} $OCAMLFIND_DESTDIR/FrontC/META";
 }
