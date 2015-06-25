From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isabelle: make texlive dependency optional
Date: Thu, 25 Jun 2015 21:46:03 +0000
Message-ID: <8510.patch.4fe281cfa3de@nixpkgs.nixlore.dev>
In-Reply-To: <8510@nixpkgs.nixlore.dev>
References: <8510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8510/commits/4fe281cfa3deff78d66cb43f8ecfc14e7c3a0fd8
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/isabelle/default.nix        | 56 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 34 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index dc137423ae28..293159010d05 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -1,5 +1,9 @@
-{ stdenv, fetchurl, perl, nettools, java, polyml, proofgeneral, texLive }:
-# nettools needed for hostname
+{ stdenv, fetchurl, perl, java, polyml, proofgeneral
+, texLiveSupport ? false, texLive ? null
+, nettools # nettools needed for hostname
+}:
+
+assert texLiveSupport -> texLive != null;
 
 let
   dirname = "Isabelle2015";
@@ -25,28 +29,32 @@ stdenv.mkDerivation {
 
   sourceRoot = dirname;
 
-  postPatch = ''
-    ENV=$(type -p env)
-    patchShebangs "."
-    substituteInPlace lib/Tools/env \
-      --replace /usr/bin/env $ENV
-    substituteInPlace lib/Tools/install \
-      --replace /usr/bin/env $ENV
-    substituteInPlace lib/Tools/latex \
-      --replace '$ISABELLE_LATEX' ${texLive}/bin/latex \
-      --replace '$ISABELLE_PDFLATEX' ${texLive}/bin/pdflatex \
-      --replace '$ISABELLE_BIBTEX' ${texLive}/bin/bibtex \
-      --replace '$ISABELLE_MAKEINDEX' ${texLive}/bin/mkindex
-    sed -i 's|isabelle_java java|${java}/bin/java|g' lib/Tools/java
-    substituteInPlace etc/settings \
-      --subst-var-by ML_HOME "${polyml}/bin" \
-      --subst-var-by PROOFGENERAL_HOME "${proofgeneral}/share/emacs/site-lisp/ProofGeneral"
-    substituteInPlace contrib/jdk/etc/settings \
-      --replace ISABELLE_JDK_HOME= '#ISABELLE_JDK_HOME='
-    substituteInPlace contrib/polyml-*/etc/settings \
-      --replace 'ML_HOME="$POLYML_HOME/$ML_PLATFORM"' \
-                "ML_HOME=\"${polyml}/bin\""
-  '';
+  postPatch = stdenv.lib.concatStrings [
+    ''
+      ENV=$(type -p env)
+      patchShebangs "."
+      substituteInPlace lib/Tools/env \
+        --replace /usr/bin/env $ENV
+      substituteInPlace lib/Tools/install \
+        --replace /usr/bin/env $ENV
+      sed -i 's|isabelle_java java|${java}/bin/java|g' lib/Tools/java
+      substituteInPlace etc/settings \
+        --subst-var-by ML_HOME "${polyml}/bin" \
+        --subst-var-by PROOFGENERAL_HOME "${proofgeneral}/share/emacs/site-lisp/ProofGeneral"
+      substituteInPlace contrib/jdk/etc/settings \
+        --replace ISABELLE_JDK_HOME= '#ISABELLE_JDK_HOME='
+      substituteInPlace contrib/polyml-*/etc/settings \
+        --replace 'ML_HOME="$POLYML_HOME/$ML_PLATFORM"' \
+                  "ML_HOME=\"${polyml}/bin\""
+    ''
+    (stdenv.lib.optionalString texLiveSupport ''
+      substituteInPlace lib/Tools/latex \
+        --replace '$ISABELLE_LATEX' ${texLive}/bin/latex \
+        --replace '$ISABELLE_PDFLATEX' ${texLive}/bin/pdflatex \
+        --replace '$ISABELLE_BIBTEX' ${texLive}/bin/bibtex \
+        --replace '$ISABELLE_MAKEINDEX' ${texLive}/bin/mkindex
+    '')
+  ];
 
   buildPhase = ''
     pushd contrib/exec_process*/
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22316f898241..f7fc6662e450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14433,10 +14433,10 @@ let
     camlp5 = ocamlPackages.camlp5_strict;
   };
 
-  isabelle = import ../applications/science/logic/isabelle {
-    inherit (pkgs) stdenv fetchurl nettools perl polyml texLive;
+  isabelle = callPackage ../applications/science/logic/isabelle {
     inherit (pkgs.emacs24Packages) proofgeneral;
     java = if stdenv.isLinux then jre else jdk;
+    texLiveSupport = false;
   };
 
   iprover = callPackage ../applications/science/logic/iprover {};
