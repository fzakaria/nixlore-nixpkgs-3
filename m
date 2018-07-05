From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] treewide: use wrapCommand for .jar files
Date: Thu, 05 Jul 2018 15:56:31 +0000
Message-ID: <43074.patch.533be60f8ee9@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/533be60f8ee9794c7448f49cd5eaf688ca5976ed
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually we want to compile .java files directly but ocassionaly this
is not possible. The most common reason is the code is closed source.
Any way, the .jar format is about as cross-platform as you can get so
it makes sense to support it. Adding the wrapCommand simplifies these
derivations greatly.
---
 .../science/biology/picard-tools/default.nix  | 26 +++++---------
 .../science/biology/varscan/default.nix       | 24 ++++---------
 .../science/logic/logisim/default.nix         | 31 ++++++----------
 .../science/programming/plm/default.nix       | 34 +++++++-----------
 pkgs/servers/monitoring/seyren/default.nix    | 23 +++++-------
 pkgs/tools/misc/plantuml/default.nix          | 35 ++++++-------------
 6 files changed, 56 insertions(+), 117 deletions(-)

diff --git a/pkgs/applications/science/biology/picard-tools/default.nix b/pkgs/applications/science/biology/picard-tools/default.nix
index 830f4af514a5..41f9f77250b0 100644
--- a/pkgs/applications/science/biology/picard-tools/default.nix
+++ b/pkgs/applications/science/biology/picard-tools/default.nix
@@ -1,26 +1,16 @@
-{stdenv, fetchurl, jre, makeWrapper}:
+{ wrapCommand, fetchurl, jre, lib }:
 
-stdenv.mkDerivation rec {
-  name = "picard-tools-${version}";
+let
   version = "2.18.7";
-
-  src = fetchurl {
+  jar = fetchurl {
     url = "https://github.com/broadinstitute/picard/releases/download/${version}/picard.jar";
     sha256 = "00p5wmd3kb7pr3yvsqz660fsk845dwgj76bllwjfrbiscjdyhy9f";
   };
-
-  buildInputs = [ jre makeWrapper ];
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out/libexec/picard
-    cp $src $out/libexec/picard/picard.jar
-    mkdir -p $out/bin
-    makeWrapper ${jre}/bin/java $out/bin/picard --add-flags "-jar $out/libexec/picard/picard.jar"
-  '';
-
-  meta = with stdenv.lib; {
+in wrapCommand "picard" {
+  inherit version;
+  executable = "${jre}/bin/java";
+  makeWrapperArgs = [ "--add-flags -jar" "--add-flags ${jar}"];
+  meta = with lib; {
     description = "Tools for high-throughput sequencing (HTS) data and formats such as SAM/BAM/CRAM and VCF.";
     license = licenses.mit;
     homepage = https://broadinstitute.github.io/picard/;
diff --git a/pkgs/applications/science/biology/varscan/default.nix b/pkgs/applications/science/biology/varscan/default.nix
index f685031e87e4..b307c449dbf4 100644
--- a/pkgs/applications/science/biology/varscan/default.nix
+++ b/pkgs/applications/science/biology/varscan/default.nix
@@ -1,24 +1,15 @@
-{stdenv, fetchurl, jre, makeWrapper}:
+{stdenv, fetchurl, jre, wrapCommand}:
 
-stdenv.mkDerivation rec {
-  name = "varscan-${version}";
+let
   version = "2.4.2";
-
-  src = fetchurl {
+  jar = fetchurl {
     url = "https://github.com/dkoboldt/varscan/releases/download/${version}/VarScan.v${version}.jar";
     sha256 = "0cfhshinyqgwc6i7zf8lhbfybyly2x5anrz824zyvdhzz5i69zrl";
   };
-
-  buildInputs = [ jre makeWrapper ];
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out/libexec/varscan
-    cp $src $out/libexec/varscan/varscan.jar
-    mkdir -p $out/bin
-    makeWrapper ${jre}/bin/java $out/bin/varscan --add-flags "-jar $out/libexec/varscan/varscan.jar"
-  '';
+in wrapCommand "varscan" {
+  inherit version;
+  executable = "${jre}/bin/java";
+  makeWrapperArgs = [ "--add-flags -jar" "--add-flags ${jar}" ];
 
   meta = with stdenv.lib; {
     description = "Variant calling and somatic mutation/CNV detection for next-generation sequencing data";
@@ -32,5 +23,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ jbedo ];
     platforms = platforms.all;
   };
-
 }
diff --git a/pkgs/applications/science/logic/logisim/default.nix b/pkgs/applications/science/logic/logisim/default.nix
index db784237ea91..a71dbff9581a 100644
--- a/pkgs/applications/science/logic/logisim/default.nix
+++ b/pkgs/applications/science/logic/logisim/default.nix
@@ -1,28 +1,19 @@
-{ stdenv, fetchurl, jre, makeWrapper }:
+{ wrapCommand, lib, fetchurl, jre, makeWrapper }:
 
-let version = "2.7.1"; in
-
-stdenv.mkDerivation {
-  name = "logisim-${version}";
-  
-  src = fetchurl {
+let
+  version = "2.7.1";
+  jar = fetchurl {
     url = "mirror://sourceforge/project/circuit/2.7.x/${version}/logisim-generic-${version}.jar";
     sha256 = "1hkvc9zc7qmvjbl9579p84hw3n8wl3275246xlzj136i5b0phain";
   };
-  
-  phases = [ "installPhase" ];
-
-  nativeBuildInputs = [makeWrapper];
-
-  installPhase = ''
-    mkdir -pv $out/bin
-    makeWrapper ${jre}/bin/java $out/bin/logisim --add-flags "-jar $src"
-  '';
-  
-  meta = {
+in wrapCommand "logisim" {
+  inherit version;
+  executable = "${jre}/bin/java";
+  makeWrapperArgs = [ "--add-flags -jar" "--add-flags ${jar}" ];
+  meta = with lib; {
     homepage = http://ozark.hendrix.edu/~burch/logisim;
     description = "Educational tool for designing and simulating digital logic circuits";
-    license = stdenv.lib.licenses.gpl2Plus;
-    platforms = stdenv.lib.platforms.unix;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/applications/science/programming/plm/default.nix b/pkgs/applications/science/programming/plm/default.nix
index f46f7afb659c..2b2c1edfbda0 100644
--- a/pkgs/applications/science/programming/plm/default.nix
+++ b/pkgs/applications/science/programming/plm/default.nix
@@ -1,36 +1,26 @@
-{stdenv, fetchurl, makeWrapper, jre, gcc, valgrind}:
+{ lib, wrapCommand, fetchurl, jre, gcc, valgrind }:
 # gcc and valgrind are not strict dependencies, they could be made
 # optional. They are here because plm can only help you learn C if you
 # have them installed.
-stdenv.mkDerivation rec {
+
+let
   major = "2";
   minor = "5";
-  version = "${major}-${minor}";
-  name = "plm-${version}";
-
-  src = fetchurl {
+  version = "${major}.${minor}";
+  jar = fetchurl {
     url = "http://webloria.loria.fr/~quinson/Teaching/PLM/plm-${major}_${minor}.jar";
     sha256 = "0m17cxa3nxi2cbswqvlfzp0mlfi3wrkw8ry2xhkxy6aqzm2mlgcc";
-    name = "${name}.jar";
   };
-
-  buildInputs = [ makeWrapper jre gcc valgrind ];
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p "$prefix/bin"
-
-    makeWrapper ${jre}/bin/java $out/bin/plm \
-      --add-flags "-jar $src" \
-      --prefix PATH : "$PATH"
-  '';
-
-  meta = with stdenv.lib; {
+in wrapCommand "plm" {
+  inherit version;
+  executable = "${jre}/bin/java";
+  makeWrapperArgs = [ "--add-flags -jar" "--add-flags ${jar}"
+                      "--prefix PATH : ${lib.makeBinPath [gcc valgrind]}"];
+  meta = with lib; {
     description = "Free cross-platform programming exerciser";
     homepage = http://webloria.loria.fr/~quinson/Teaching/PLM/;
     license = licenses.gpl3;
     maintainers = [ ];
-    platforms = stdenv.lib.platforms.all;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/servers/monitoring/seyren/default.nix b/pkgs/servers/monitoring/seyren/default.nix
index ab8365c23f81..ddd8063c2c03 100644
--- a/pkgs/servers/monitoring/seyren/default.nix
+++ b/pkgs/servers/monitoring/seyren/default.nix
@@ -1,24 +1,17 @@
-{ stdenv, fetchurl, makeWrapper, jre }:
+{ wrapCommand, fetchurl, lib, makeWrapper, jre }:
 
-stdenv.mkDerivation rec {
-  name = "seyren-${version}";
+let
   version = "1.1.0";
-
-  src = fetchurl {
+  jar = fetchurl {
     url = "https://github.com/scobal/seyren/releases/download/${version}/seyren-${version}.jar";
     sha256 = "10m64zdci4swlvivii1jnmrwfi461af3xvn0xvwvy7i8kyb56vrr";
   };
 
-  phases = ["installPhase"];
-
-  buildInputs = [ makeWrapper jre ];
-
-  installPhase = ''
-    mkdir -p "$out"/bin
-    makeWrapper "${jre}/bin/java" "$out"/bin/seyren --add-flags "-jar $src"
-  '';
-
-  meta = with stdenv.lib; {
+in wrapCommand "seyren" {
+  inherit version;
+  executable = "${jre}/bin/java";
+  makeWrapperArgs = [ "--add-flags -jar" "--add-flags ${jar}" ];
+  meta = with lib; {
     description = "An alerting dashboard for Graphite";
     homepage = https://github.com/scobal/seyren;
     license = licenses.asl20;
diff --git a/pkgs/tools/misc/plantuml/default.nix b/pkgs/tools/misc/plantuml/default.nix
index 2eb6f1aa8e6d..af8f70c32622 100644
--- a/pkgs/tools/misc/plantuml/default.nix
+++ b/pkgs/tools/misc/plantuml/default.nix
@@ -1,32 +1,17 @@
-{ stdenv, fetchurl, jre, graphviz }:
+{ wrapCommand, lib, fetchurl, jre, graphviz }:
 
-stdenv.mkDerivation rec {
-  version = "1.2017.18";
-  name = "plantuml-${version}";
-
-  src = fetchurl {
+let
+  jar = fetchurl {
     url = "mirror://sourceforge/project/plantuml/${version}/plantuml.${version}.jar";
     sha256 = "0ssfg6lpk41ydhxhi6y6c9ca3hpql6gg3bxjws8vrx9s3s6r5rb0";
   };
-
-  # It's only a .jar file and a shell wrapper
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    mkdir -p "$out/lib"
-
-    cp "$src" "$out/lib/plantuml.jar"
-
-    cat > "$out/bin/plantuml" << EOF
-    #!${stdenv.shell}
-    export GRAPHVIZ_DOT="${graphviz}/bin/dot"
-    exec "${jre}/bin/java" -jar "$out/lib/plantuml.jar" "\$@"
-    EOF
-    chmod a+x "$out/bin/plantuml"
-  '';
-
-  meta = with stdenv.lib; {
+  version = "1.2017.18";
+in wrapCommand "plantuml" {
+  inherit version;
+  executable = "${jre}/bin/java";
+  makeWrapperArgs = [ "--add-flags -jar" "--add-flags $jar"
+                      "--set GRAPHVIZ_DOT ${graphviz}/bin/dot"];
+  meta = with lib; {
     description = "Draw UML diagrams using a simple and human readable text description";
     homepage = http://plantuml.sourceforge.net/;
     # "java -jar plantuml.jar -license" says GPLv3 or later
