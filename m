From: "Jorge and Stefan" <info@bitcoinprivacy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] indentation fixed
Date: Thu, 29 Sep 2016 09:40:03 +0000
Message-ID: <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
In-Reply-To: <19073@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073/commits/e95d939ee348330b237fe3caf0dce7edd8096eda
X-GitHub-Login: stefanwouldgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bge/default.nix | 54 ++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
index ff977023202c..9df6d3cc0cf8 100644
--- a/pkgs/servers/bge/default.nix
+++ b/pkgs/servers/bge/default.nix
@@ -1,24 +1,24 @@
 {sbt,stdenv, fetchFromGitHub, jdk, makeWrapper}:
 
 with stdenv.lib;
- stdenv.mkDerivation {
-    name = "bge-3.1";
-
-    meta = {
-      description = "A blockchain analysis server";
-      longDescription = "Bitcoin Graph Explorer is a live bitcoin blockchain analysis server including a REST API. It is written in Scala.";
-      homepage = "https://bitcoinprivacy.net";
-      maintainers =  with maintainers; [ jorgemartinezpizarro stefanwouldgo ];
-      license = licenses.asl20;
-    };
-
-    buildInputs = [sbt makeWrapper];
-
-    buildPhase =  let
-      sbtBootDir = "./.sbt/boot/";
-      sbtIvyHome = "/var/tmp/`whoami`/.ivy";
-      sbtOpts = "-XX:PermSize=190m -Dsbt.boot.directory=${sbtBootDir} -Dsbt.ivy.home=${sbtIvyHome}";
-      in ''
+stdenv.mkDerivation {
+  name = "bge-3.1";
+
+  meta = {
+    description = "A blockchain analysis server";
+    longDescription = "Bitcoin Graph Explorer is a live bitcoin blockchain analysis server including a REST API. It is written in Scala.";
+    homepage = "https://bitcoinprivacy.net";
+    maintainers =  with maintainers; [ jorgemartinezpizarro stefanwouldgo ];
+    license = licenses.asl20;
+  };
+
+  buildInputs = [sbt makeWrapper];
+
+  buildPhase =  let
+    sbtBootDir = "./.sbt/boot/";
+    sbtIvyHome = "/var/tmp/`whoami`/.ivy";
+    sbtOpts = "-XX:PermSize=190m -Dsbt.boot.directory=${sbtBootDir} -Dsbt.ivy.home=${sbtIvyHome}";
+  in ''
         mkdir -p ${sbtBootDir}
         mkdir -p ${sbtIvyHome}
         sbt ${sbtOpts} assembly publish-local
@@ -29,7 +29,7 @@ with stdenv.lib;
         cd ..
       '';
 
-    installPhase = ''
+  installPhase = ''
       mkdir -p $out
       mkdir -p $out/bin/
       cp  ./target/scala-2.11/bge-assembly-3.1.jar $out
@@ -39,16 +39,16 @@ with stdenv.lib;
       wrapProgram $out/bin/bge --suffix LD_LIBRARY_PATH : ${stdenv.cc.cc.lib}/lib                 
     '';
 
-    src = fetchFromGitHub {
-      rev = "3.1";
-      owner = "bitcoinprivacy";
-      repo = "Bitcoin-Graph-Explorer";
-      sha256 = "062dfj4vc1r9q2dcppij2k16plv26xabvabn5qa9cq39289797vd";
-    };
+  src = fetchFromGitHub {
+    rev = "3.1";
+    owner = "bitcoinprivacy";
+    repo = "Bitcoin-Graph-Explorer";
+    sha256 = "062dfj4vc1r9q2dcppij2k16plv26xabvabn5qa9cq39289797vd";
+  };
 
-    JAVA_HOME = "${jdk}";
+  JAVA_HOME = "${jdk}";
 
-    shellHook = ''
+  shellHook = ''
 
     export PS1="BGE > " '';
 }
