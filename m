From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spark: 1.6.0 -> 1.6.2 spark-shell still has some problems due to a hard coded path to /bin/ls in org.apache.hadoop.util.Shell.class
Date: Wed, 19 Oct 2016 21:24:23 +0000
Message-ID: <19705.patch.f803cb73f25f@nixpkgs.nixlore.dev>
In-Reply-To: <19705@nixpkgs.nixlore.dev>
References: <19705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19705/commits/f803cb73f25fd3be030e26659333966276805738
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/spark/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index b4c20e22680b..de94c4707c39 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -6,15 +6,17 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name    = "spark-${version}";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchzip {
     url    = "mirror://apache/spark/${name}/${name}-bin-cdh4.tgz";
-    sha256 = "19ycx1r8g82vkvzmn9wxkssmv2damrg72yfmrgzpc6xyh071g91c";
+    sha256 = "1wiwfz68npsznq63xyxghhn161ynhvyjwnspbr8cl7n101vm7ic7";
   };
 
   buildInputs = [ makeWrapper jre pythonPackages.python pythonPackages.numpy ]
-    ++ optional mesosSupport mesos;
+  # remove mesos dependency temporarily as it is broken atm
+  # ++ optional mesosSupport mesos
+  ;
 
   untarDir = "${name}-bin-cdh4";
   installPhase = ''
@@ -41,7 +43,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description      = "Lightning-fast cluster computing";
+    description      = "A fast and general engine for large-scale data processing. ";
     homepage         = "http://spark.apache.org";
     license          = stdenv.lib.licenses.asl20;
     platforms        = stdenv.lib.platforms.all;
