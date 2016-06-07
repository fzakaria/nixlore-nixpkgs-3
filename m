From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] weka: 3.6.12 -> 3.8.0
Date: Tue, 07 Jun 2016 21:20:19 +0000
Message-ID: <16055.patch.46e9ced63fa1@nixpkgs.nixlore.dev>
In-Reply-To: <16055@nixpkgs.nixlore.dev>
References: <16055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16055/commits/46e9ced63fa1d81d80f8e5fd8f9f2d10ef185042
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/weka/default.nix             | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/math/weka/default.nix b/pkgs/applications/science/math/weka/default.nix
index 3d59898098cb..c857b1ed2e1b 100644
--- a/pkgs/applications/science/math/weka/default.nix
+++ b/pkgs/applications/science/math/weka/default.nix
@@ -1,29 +1,30 @@
 { stdenv, fetchurl, jre, unzip }:
 
-stdenv.mkDerivation {
-  name = "weka-3.6.12";
-  
+stdenv.mkDerivation rec {
+  name = "weka-${version}";
+  version = "3-8-0";
+
   src = fetchurl {
-    url = "mirror://sourceforge/weka/weka-3-6-12.zip";
-    sha256 = "0sdhiv1nr5rxgjry05srsnynsydkyny79zvaxdj6dk8m1768qksh";
+    url = "mirror://sourceforge/weka/${name}.zip";
+    sha256 = "2586298688059a025e2810b1ffc73f4fb3cf81ebf2183d8d19b0763d33857f61";
   };
 
   buildInputs = [ unzip ];
-  
+
   # The -Xmx1000M comes suggested from their download page:
   # http://www.cs.waikato.ac.nz/ml/weka/downloading.html
   installPhase = ''
     mkdir -pv $out/share/weka $out/bin
     cp -Rv * $out/share/weka
-    
+
     cat > $out/bin/weka << EOF
     #!${stdenv.shell}
     ${jre}/bin/java -Xmx1000M -jar $out/share/weka/weka.jar
     EOF
-    
+
     chmod +x $out/bin/weka
   '';
-  
+
   meta = {
     homepage = "http://www.cs.waikato.ac.nz/ml/weka/";
     description = "Collection of machine learning algorithms for data mining tasks";
