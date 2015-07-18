From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:36 +0000
Message-ID: <8881.patch.25956246017d@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/25956246017d8532016a580665272e7b1527b6f2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/orbit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/orbit/default.nix b/pkgs/games/orbit/default.nix
index de4c84f010cd..e6f94d71d1ee 100644
--- a/pkgs/games/orbit/default.nix
+++ b/pkgs/games/orbit/default.nix
@@ -11,7 +11,7 @@ with builderDefs;
 
 		buildInputs = [mesa libXi libXt libXext libX11 libXmu freeglut];
 		configureFlags = [];
-		debianPatch = 
+		debianPatch =
 		fetchurl {
 			url = http://ftp.de.debian.org/debian/pool/main/s/space-orbit/space-orbit_1.01-9.diff.gz;
 			sha256 = "1v3s97day6fhv08l2rn81waiprhi1lfyjjsj55axfh6n6zqfn1w2";
@@ -20,12 +20,12 @@ with builderDefs;
 			gunzip < ${debianPatch} | patch -Np1
                         cd src
 			sed -e 's@/usr/share/games/orbit/@'$out'/dump/@g' -i *.c
-                        sed -e '/DIR=/d; s/-lesd//; s/-DESD//;' -i Makefile 
-                        make 
+                        sed -e '/DIR=/d; s/-lesd//; s/-DESD//;' -i Makefile
+                        make
                         mkdir -p $out/bin
                         cp -r .. $out/dump
                         cat >$out/bin/space-orbit <<EOF
-#! /bin/sh
+#! ${stdenv.shell}
 $out/dump/orbit "\$@"
 EOF
                         chmod a+x $out/bin/space-orbit
@@ -35,7 +35,7 @@ EOF
 stdenv.mkDerivation rec {
 	name = "space-orbit-1.01";
 	builder = writeScript (name + "-builder")
-		(textClosure localDefs 
+		(textClosure localDefs
 			[ customBuild doForceShare doPropagate]);
 	meta = {
 		description = "Orbit space flight simulator";
