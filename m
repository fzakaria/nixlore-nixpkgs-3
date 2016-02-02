From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] install into fake maven m2 repo
Date: Tue, 02 Feb 2016 15:15:45 +0000
Message-ID: <12770.patch.1ce13d8d9e1a@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/1ce13d8d9e1a2673d795fad666c6d88d84fe32ac
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/m2install.nix   | 15 +++++++++++++++
 pkgs/development/java-modules/maven-build.nix | 18 ++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/java-modules/m2install.nix
 create mode 100644 pkgs/development/java-modules/maven-build.nix

diff --git a/pkgs/development/java-modules/m2install.nix b/pkgs/development/java-modules/m2install.nix
new file mode 100644
index 000000000000..9c3b23bb7b4f
--- /dev/null
+++ b/pkgs/development/java-modules/m2install.nix
@@ -0,0 +1,15 @@
+{ stdenv, fetchurl }:
+{ version, name, src, m2Path, m2File }: 
+
+
+stdenv.mkDerivation rec {
+  inherit name src m2Path m2File;
+
+  installPhase = ''
+    echo $out
+    mkdir -p $out/m2/$m2Path
+    cp $src $out/m2/$m2Path/$m2File
+  '';
+
+  phases = "installPhase";
+}
diff --git a/pkgs/development/java-modules/maven-build.nix b/pkgs/development/java-modules/maven-build.nix
new file mode 100644
index 000000000000..c7f27fff7141
--- /dev/null
+++ b/pkgs/development/java-modules/maven-build.nix
@@ -0,0 +1,18 @@
+{ stdenv, maven, rsync }:
+{ mavenDeps, src, name, meta }: 
+
+
+stdenv.mkDerivation rec {
+  inherit mavenDeps src name meta;
+
+  propagatedBuildInput = [ rsync maven ] ++ mavenDeps;
+
+  buildPhase = ''
+    mkdir -p $out/m2
+    ${rsync}/bin/rsync -r -a ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/*") mavenDeps)} $out/m2
+    echo "<settings><mirrors>\
+    	<mirror><id>tmpm2</id><url>file://$out/m2</url><mirrorOf>*</mirrorOf></mirror></mirrors>\
+    	<localRepository>$out/m2</localRepository></settings>" >> $out/m2/settings.xml
+    ${maven}/bin/mvn clean package -Dmaven.test.skip=true -gs $out/m2/settings.xml
+  '';
+}
