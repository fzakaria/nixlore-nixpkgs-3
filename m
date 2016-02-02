From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] Do not copy files, symlink into m2
Date: Tue, 02 Feb 2016 15:15:57 +0000
Message-ID: <12770.patch.1d8f4de01398@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/1d8f4de01398806adf68995d65ffea4844ab6c9b
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/maven-build.nix | 7 ++++---
 pkgs/development/java-modules/poms.nix        | 2 +-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/java-modules/maven-build.nix b/pkgs/development/java-modules/maven-build.nix
index beba3a5a184c..bc6ef86584bb 100644
--- a/pkgs/development/java-modules/maven-build.nix
+++ b/pkgs/development/java-modules/maven-build.nix
@@ -1,15 +1,16 @@
-{ stdenv, maven, rsync }:
+{ stdenv, maven }:
 { mavenDeps, src, name, meta, m2Path }:
 
 
 stdenv.mkDerivation rec {
   inherit mavenDeps src name meta m2Path;
 
-  propagatedBuildInput = [ rsync maven ] ++ mavenDeps;
+  propagatedBuildInput = [ maven ] ++ mavenDeps;
 
   buildPhase = ''
     mkdir -p $out/m2/${m2Path}
-    ${rsync}/bin/rsync -r -a ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/*") mavenDeps)} $out/m2
+    find ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/") mavenDeps)} -type d -printf '%P\n' | xargs -I {} mkdir -vp $out/m2/{}
+    cp -rs ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/*") mavenDeps)} $out/m2
     echo "<settings><mirrors>\
     	<mirror><id>tmpm2</id><url>file://$out/m2</url><mirrorOf>*</mirrorOf></mirror></mirrors>\
     	<localRepository>$out/m2</localRepository></settings>" >> $out/m2/settings.xml
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 8ef445ebbbb8..e7846c42f786 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -106,7 +106,7 @@ rec {
     name = "maven-parent";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-5/pom.xml";
-      sha256 = "10wj48s4n0ir61apmsq1s94sixh3azknpky5nh6vwihs5v32srld";
+      sha256 = "0l5xcmkk0h3r47lpdny9a9zd5w0v48pk702kqhimh5bkj4i2lz2x";
     };
     m2Path = "org/apache/maven/maven-parent/5";
     m2File = "maven-parent-5.pom";
