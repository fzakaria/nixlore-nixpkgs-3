From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 18:21:41 +0000
Message-ID: <53769.patch.40a2e4ff428b@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769/commits/40a2e4ff428bb5574e38d79466203c38478dea87
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/bftools/default.nix       | 22 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 ++--
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
index 8ba39e7f28ff..aa30cbfc5ca7 100644
--- a/pkgs/applications/science/biology/bftools/default.nix
+++ b/pkgs/applications/science/biology/bftools/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, pkgs, fetchurl, unzip, openjdk }:
+{ stdenv, lib, makeWrapper, fetchurl, unzip, openjdk }:
 
 stdenv.mkDerivation rec {
   name = "bftools-${version}";
@@ -11,25 +11,23 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp ./* $out/
-    for script in $(find . -maxdepth 1 -perm -111 -type f); do
-      ln -s $out/$script $out/bin/$script
-    done
+    cp $(find ./* -maxdepth 1 ! -path "*.bat") $out/
   '';
 
   postFixup = ''
-        for script in "$out"/bin/*; do
-          wrapProgram "$script" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"
-        done
-      '';
+    for script in "$out"/bin/*; do
+      wrapProgram "$script" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"
+    done
+  '';
 
-  buildInputs = [ unzip pkgs.makeWrapper ];
+  buildInputs = [ unzip ];
 
-  # phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
+  nativeBuildInputs = [ makeWrapper ];
 
   meta = with stdenv.lib; {
-    description = "A bundle of scripts for using Bio-Formats on the command line with bioformats_package.jar already included.";
+    description = "A bundle of scripts for using Bio-Formats on the command line with bioformats_package.jar already included";
     license = licenses.gpl3;
+    meta.platforms = platforms.all;
     homepage = https://www.openmicroscopy.org/bio-formats/;
     maintainers = [ maintainers.tbenst ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f4fbf503033..b4ed5f6001a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,8 +964,6 @@ in
 
   bfr = callPackage ../tools/misc/bfr { };
 
-  bftools = callPackage ../applications/science/biology/bftools { };
-
   bibtool = callPackage ../tools/misc/bibtool { };
 
   bibutils = callPackage ../tools/misc/bibutils { };
@@ -21424,6 +21422,8 @@ in
 
   bcftools = callPackage ../applications/science/biology/bcftools { };
 
+  bftools = callPackage ../applications/science/biology/bftools { };
+
   conglomerate = callPackage ../applications/science/biology/conglomerate { };
 
   dcm2niix = callPackage ../applications/science/biology/dcm2niix { };
