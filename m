From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: 1.8.0 -> 1.9.0
Date: Sat, 09 Dec 2017 21:35:00 +0000
Message-ID: <32527.patch.b253e7a0441e@nixpkgs.nixlore.dev>
In-Reply-To: <32527@nixpkgs.nixlore.dev>
References: <32527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32527/commits/b253e7a0441e76de697409d4db41ce0c0b3bd8c7
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/clojure/default.nix          | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
index ed2c4db20f7c..1407dfd6024a 100644
--- a/pkgs/development/interpreters/clojure/default.nix
+++ b/pkgs/development/interpreters/clojure/default.nix
@@ -1,23 +1,32 @@
-{ stdenv, fetchurl, unzip, ant, jdk, makeWrapper }:
+{ stdenv, fetchurl, jdk, makeWrapper, rlwrap }:
 
-let version = "1.8.0"; in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "clojure-${version}";
+  version = "1.9.0";
+  tools-version = "273";
+  clj-tools = "clojure-tools-${version}.${tools-version}";
 
   src = fetchurl {
-    url = "http://repo1.maven.org/maven2/org/clojure/clojure/${version}/clojure-${version}.zip";
-    sha256 = "1nip095fz5c492sw15skril60i1vd21ibg6szin4jcvyy3xr6cym";
+    url = "https://download.clojure.org/install/${clj-tools}.tar.gz";
+    sha256 = "0xmrq3xvr002jgq8m1j0y5ld0rcr49608g3gqxgyxzjqswacglb4";
   };
 
-  buildInputs = [ unzip ant jdk makeWrapper ];
+  buildInputs = [ jdk makeWrapper ];
 
-  buildPhase = "ant jar";
+  buildPhase = null;
 
   installPhase = ''
-    mkdir -p $out/share/java $out/bin
-    install -t $out/share/java clojure.jar
-    makeWrapper ${jdk.jre}/bin/java $out/bin/clojure --add-flags "-cp $out/share/java/clojure.jar clojure.main"
+    mkdir -p $out/clojure/libexec $out/bin
+    cp -t $out/clojure/libexec ${clj-tools}.jar
+    cp -t $out/clojure deps.edn example-deps.edn
+
+    sed -i -e "s@PREFIX@$out/clojure@g" clojure
+    install -t $out/bin clojure clj
+
+    wrapProgram $out/bin/clojure --set JAVA_CMD ${jdk.jre}/bin/java
+    wrapProgram $out/bin/clj \
+      --prefix PATH : "${stdenv.lib.makeBinPath [ rlwrap ]}" \
+      --prefix PATH : "$out/bin"
   '';
 
   meta = with stdenv.lib; {
