From: "Gregor Kleen" <gkleen@yggdrasil.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Depend on java 1.8 explicitly
Date: Thu, 26 Jan 2017 11:01:27 +0000
Message-ID: <22173.patch.1acde609bf37@nixpkgs.nixlore.dev>
In-Reply-To: <22173@nixpkgs.nixlore.dev>
References: <22173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22173/commits/1acde609bf373089b4a5849760046cb92cd172db
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gcs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/gcs/default.nix b/pkgs/games/gcs/default.nix
index c2106a58f02a..1d96d056a822 100644
--- a/pkgs/games/gcs/default.nix
+++ b/pkgs/games/gcs/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, runCommand
-, jdk, ant
-, jre, makeWrapper
+, jdk8, ant
+, jre8, makeWrapper
 , findutils
 }:
 
@@ -43,7 +43,7 @@ in stdenv.mkDerivation rec {
     cp -r ${library} gcs_library
   '';
 
-  buildInputs = [ jdk jre ant makeWrapper ];
+  buildInputs = [ jdk8 jre8 ant makeWrapper ];
   buildPhase = ''
     cd apple_stubs
     ant
@@ -62,7 +62,7 @@ in stdenv.mkDerivation rec {
 
     find gcs/libraries toolkit/libraries apple_stubs/ \( -name '*.jar' -and -not -name '*-src.jar' \) -exec cp '{}' $out/share/java ';'
     
-    makeWrapper ${jre}/bin/java $out/bin/gcs \
+    makeWrapper ${jre8}/bin/java $out/bin/gcs \
       --set GCS_LIBRARY ${library} \
       --add-flags "-cp $out/share/java/gcs-${version}.jar com.trollworks.gcs.app.GCS"
   '';  
