From: "Jorge and Stefan" <info@bitcoinprivacy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bge: init at 3.1
Date: Thu, 29 Sep 2016 09:40:01 +0000
Message-ID: <19073.patch.405a52172d1d@nixpkgs.nixlore.dev>
In-Reply-To: <19073@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073/commits/405a52172d1d3f89b7073cde2337b4239f2c17e1
X-GitHub-Login: stefanwouldgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix             |  2 ++
 pkgs/servers/bge/default.nix    | 51 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/servers/bge/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 08d6c8a8a71a..03e705d0760a 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -199,6 +199,7 @@
   joamaki = "Jussi Maki <joamaki@gmail.com>";
   joelmo = "Joel Moberg <joel.moberg@gmail.com>";
   joelteon = "Joel Taylor <me@joelt.io>";
+  jorgemartinezpizarro = "Jorge Martinez Pizarro <jorgemartinezpizarro@gmail.com>";
   joko = "Ioannis Koutras <ioannis.koutras@gmail.com>";
   jonafato = "Jon Banafato <jon@jonafato.com>";
   jpbernardy = "Jean-Philippe Bernardy <jeanphilippe.bernardy@gmail.com>";
@@ -397,6 +398,7 @@
   sprock = "Roger Mason <rmason@mun.ca>";
   spwhitt = "Spencer Whitt <sw@swhitt.me>";
   SShrike = "Severen Redwood <severen@shrike.me>";
+  stefanwouldgo = "Stefan Richter <richter@cs.rwth-aachen.de>";
   stephenmw = "Stephen Weinberg <stephen@q5comm.com>";
   steveej = "Stefan Junker <mail@stefanjunker.de>";
   swarren83 = "Shawn Warren <shawn.w.warren@gmail.com>";
diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
new file mode 100644
index 000000000000..3e799bc71f69
--- /dev/null
+++ b/pkgs/servers/bge/default.nix
@@ -0,0 +1,51 @@
+{sbt,stdenv, fetchgit,jdk, makeWrapper}:
+
+with stdenv.lib;
+ stdenv.mkDerivation {
+    name = "bge";
+
+    meta = {
+     description = "Bitcoin Graph Explorer is a blockchain analysis server";
+       homepage = "https://bitcoinprivacy.net";
+       maintainers =  with maintainers; [ jorgemartinezpizarro stefanwouldgo ];
+       license = licenses.asl20;
+    };
+
+    buildPhase = let
+      sbtBootDir = "./.sbt/boot/";
+      sbtIvyHome = "/var/tmp/`whoami`/.ivy";
+      sbtOpts = "-XX:PermSize=190m -Dsbt.boot.directory=${sbtBootDir} -Dsbt.ivy.home=${sbtIvyHome}";
+      in ''
+        mkdir -p ${sbtBootDir}
+        mkdir -p ${sbtIvyHome}
+        sbt ${sbtOpts} assembly publish-local
+        cd api
+        mkdir -p ${sbtBootDir}
+        mkdir -p ${sbtIvyHome}
+        sbt ${sbtOpts} assembly
+        cd ..
+      '';
+
+    installPhase = ''
+     mkdir -p $out
+     mkdir -p $out/bin/
+     cp  ./target/scala-2.11/bge-assembly-3.1.jar $out
+     cp bge $out/bin/
+     cp  ./api/target/scala-2.11/bgeapi-assembly-1.0.jar $out
+     cp api/bgeapi $out/bin/
+     wrapProgram $out/bin/bge --suffix LD_LIBRARY_PATH : ${stdenv.cc.cc.lib}/lib                 
+    '';
+
+    src = fetchgit {
+    url = "git://github.com/bitcoinprivacy/Bitcoin-Graph-Explorer.git";
+    rev = "080bd1f";
+    md5 = "3928c2cea051f3a505e21c396c57d054";
+    } ;
+    JAVA_HOME = "${jdk}";
+    shellHook = ''
+
+    export PS1="BGE > " '';
+#    LD_LIBRARY_PATH="${stdenv.cc.cc}/lib64";
+
+    buildInputs = [sbt makeWrapper];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f74390771ca7..39fec98c0bc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9768,6 +9768,8 @@ in
 
   sabnzbd = callPackage ../servers/sabnzbd { };
 
+  bge = callPackage ../servers/bge { };
+  
   bind = callPackage ../servers/dns/bind { };
 
   bird = callPackage ../servers/bird { };
