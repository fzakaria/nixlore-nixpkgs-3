From: "Cody Allen" <ceedubs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] metals: init at 0.3.1
Date: Fri, 14 Dec 2018 05:02:05 +0000
Message-ID: <51988.patch.1f93509cadd2@nixpkgs.nixlore.dev>
In-Reply-To: <51988@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988/commits/1f93509cadd23917209c58c7647e6272ea066dfa
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Metals](https://scalameta.org/metals/) is a language server for the
Scala programming language.
---
 maintainers/maintainer-list.nix           |  5 +++
 pkgs/development/tools/metals/default.nix | 52 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/tools/metals/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7a0ff6fe4379..c986d534d173 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -743,6 +743,11 @@
     github = "cdepillabout";
     name = "Dennis Gosnell";
   };
+  ceedubs = {
+    email = "ceedubs@gmail.com";
+    github = "ceedubs";
+    name = "Cody Allen";
+  };
   cfouche = {
     email = "chaddai.fouche@gmail.com";
     github = "Chaddai";
diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
new file mode 100644
index 000000000000..9a06e3efc2d3
--- /dev/null
+++ b/pkgs/development/tools/metals/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, lib, fetchurl, coursier, jdk, jre, makeWrapper }:
+
+let
+  baseName = "metals";
+  version = "0.3.1";
+  deps = stdenv.mkDerivation {
+    name = "${baseName}-deps-${version}";
+    buildCommand = ''
+      export COURSIER_CACHE=$(pwd)
+      ${coursier}/bin/coursier fetch org.scalameta:metals_2.12:${version} \
+        -r "sonatype:releases" > deps
+      mkdir -p $out/share/java
+      cp -n $(< deps) $out/share/java/
+    '';
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash     = "09p0y9fh6awl3vrdxwa3jd33y7q0kk97sv45lxyh5a2ri5d85wnc";
+  };
+in
+stdenv.mkDerivation {
+  name = "${baseName}-${version}";
+  version = version;
+
+  buildInputs = [ jdk makeWrapper deps ];
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    makeWrapper ${jre}/bin/java $out/bin/metals \
+      --prefix PATH : ${lib.makeBinPath [ jdk ]} \
+      --add-flags "-cp $CLASSPATH scala.meta.metals.Main" \
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://scalameta.org/metals/;
+    license = licenses.asl20;
+    description = "Language server for Scala";
+    longDescription = ''
+      This executable includes a minimal number of flags by default, and when
+      using it, you will likely want to pass in additional flags such as:
+        -XX:+UseG1GC
+        -XX:+UseStringDeduplication
+        -Xss4m
+        -Xms1G
+        -Xmx4G
+        -Dmetals.client=vim-lsc
+    '';
+    maintainers = with maintainers; [ ceedubs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 442d5c418f02..c58c6b84cba1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8822,6 +8822,8 @@ in
 
   mage = callPackage ../development/tools/build-managers/mage { };
 
+  metals = callPackage ../development/tools/metals {};
+
   minify = callPackage ../development/web/minify { };
 
   minizinc = callPackage ../development/tools/minizinc { };
