From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isabelle: add texlive dependency
Date: Thu, 25 Jun 2015 21:46:02 +0000
Message-ID: <8510.patch.d376ea7e4277@nixpkgs.nixlore.dev>
In-Reply-To: <8510@nixpkgs.nixlore.dev>
References: <8510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8510/commits/d376ea7e42774662e3ac0d206406ca4de12387c3
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/isabelle/default.nix | 10 +++++++++-
 pkgs/top-level/all-packages.nix                      |  2 +-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index 98b71b7f5007..dc137423ae28 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl, nettools, java, polyml, proofgeneral }:
+{ stdenv, fetchurl, perl, nettools, java, polyml, proofgeneral, texLive }:
 # nettools needed for hostname
 
 let
@@ -32,6 +32,11 @@ stdenv.mkDerivation {
       --replace /usr/bin/env $ENV
     substituteInPlace lib/Tools/install \
       --replace /usr/bin/env $ENV
+    substituteInPlace lib/Tools/latex \
+      --replace '$ISABELLE_LATEX' ${texLive}/bin/latex \
+      --replace '$ISABELLE_PDFLATEX' ${texLive}/bin/pdflatex \
+      --replace '$ISABELLE_BIBTEX' ${texLive}/bin/bibtex \
+      --replace '$ISABELLE_MAKEINDEX' ${texLive}/bin/mkindex
     sed -i 's|isabelle_java java|${java}/bin/java|g' lib/Tools/java
     substituteInPlace etc/settings \
       --subst-var-by ML_HOME "${polyml}/bin" \
@@ -44,6 +49,9 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
+    pushd contrib/exec_process*/
+    ./build x86_64-linux
+    popd
     ISABELLE_JDK_HOME=${java} ./bin/isabelle build -s $theories
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f7e25d6314f..22316f898241 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14434,7 +14434,7 @@ let
   };
 
   isabelle = import ../applications/science/logic/isabelle {
-    inherit (pkgs) stdenv fetchurl nettools perl polyml;
+    inherit (pkgs) stdenv fetchurl nettools perl polyml texLive;
     inherit (pkgs.emacs24Packages) proofgeneral;
     java = if stdenv.isLinux then jre else jdk;
   };
