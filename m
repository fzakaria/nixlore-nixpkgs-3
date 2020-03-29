From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Factor out fetcher of Maven dependencies
Date: Sun, 29 Mar 2020 23:20:17 +0000
Message-ID: <83725.patch.13d1bae8366b@nixpkgs.nixlore.dev>
In-Reply-To: <83725@nixpkgs.nixlore.dev>
References: <83725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83725/commits/13d1bae8366b664c46c6b5c7650aebde6adc86d3
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are 4 slowly-diverging copies.

Added limit on number of retries.
---
 .../networking/cluster/hadoop/default.nix     | 19 +++--------
 .../science/misc/gephi/default.nix            | 25 ++++-----------
 pkgs/build-support/fetch-maven-deps.nix       | 32 +++++++++++++++++++
 .../tools/global-platform-pro/default.nix     | 25 +++------------
 pkgs/servers/exhibitor/default.nix            | 22 ++++---------
 pkgs/top-level/all-packages.nix               |  2 ++
 6 files changed, 55 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/build-support/fetch-maven-deps.nix

diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index 5fc35e6a0af1..1333235e32c7 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, pkgconfig, which, maven, cmake, jre, bash
+{ stdenv, fetchurl, fetchMavenDeps, makeWrapper, pkgconfig, which, maven, cmake, jre, bash
 , coreutils, glibc, protobuf2_5, fuse, snappy, zlib, bzip2, openssl, openssl_1_0_2
 }:
 
@@ -19,19 +19,10 @@ let
         '';
 
         # perform fake build to make a fixed-output derivation of dependencies downloaded from maven central (~100Mb in ~3000 files)
-        fetched-maven-deps = stdenv.mkDerivation {
-          name = "hadoop-${version}-maven-deps";
-          inherit src postUnpack nativeBuildInputs buildInputs;
-          buildPhase = ''
-            while mvn package -Dmaven.repo.local=$out/.m2 ${mavenFlags} -Dmaven.wagon.rto=5000; [ $? = 1 ]; do
-              echo "timeout, restart maven to continue downloading"
-            done
-          '';
-          # keep only *.{pom,jar,xml,sha1,so,dll,dylib} and delete all ephemeral files with lastModified timestamps inside
-          installPhase = ''find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete'';
-          outputHashAlgo = "sha256";
-          outputHashMode = "recursive";
-          outputHash = dependencies-sha256;
+        fetched-maven-deps = fetchMavenDeps {
+          name = "hadoop-${version}";
+          sha256 = dependencies-sha256;
+          inherit src postUnpack nativeBuildInputs buildInputs mavenFlags;
         };
 
         nativeBuildInputs = [ maven cmake pkgconfig ];
diff --git a/pkgs/applications/science/misc/gephi/default.nix b/pkgs/applications/science/misc/gephi/default.nix
index 577c8ecfa058..bebacd8f0b97 100644
--- a/pkgs/applications/science/misc/gephi/default.nix
+++ b/pkgs/applications/science/misc/gephi/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchFromGitHub, jdk, maven, javaPackages }:
+{ stdenv, fetchFromGitHub, fetchMavenDeps, jdk, maven, javaPackages }:
 
 let
+  pname = "gephi";
   version = "0.9.2";
 
   src = fetchFromGitHub {
@@ -11,27 +12,13 @@ let
   };
 
   # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)
-  deps = stdenv.mkDerivation {
-    name = "gephi-${version}-deps";
-    inherit src;
-    buildInputs = [ jdk maven ];
-    buildPhase = ''
-      while mvn package -Dmaven.repo.local=$out/.m2 -Dmaven.wagon.rto=5000; [ $? = 1 ]; do
-        echo "timeout, restart maven to continue downloading"
-      done
-    '';
-    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
-    installPhase = ''find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete'';
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = "1p7yf97dn0nvr005cbs6vdk3i341s8fya4kfccj8qqad2qgxflif";
+  deps = fetchMavenDeps {
+    inherit pname version src;
+    sha256 = "1p7yf97dn0nvr005cbs6vdk3i341s8fya4kfccj8qqad2qgxflif";
   };
 in
 stdenv.mkDerivation {
-  pname = "gephi";
-  inherit version;
-
-  inherit src;
+  inherit pname version src;
 
   buildInputs = [ jdk maven ];
 
diff --git a/pkgs/build-support/fetch-maven-deps.nix b/pkgs/build-support/fetch-maven-deps.nix
new file mode 100644
index 000000000000..2d198f3a7a37
--- /dev/null
+++ b/pkgs/build-support/fetch-maven-deps.nix
@@ -0,0 +1,32 @@
+# WARNING: this method of fetching dependencies is not deterministic, DO NOT USE IT if you can help it.
+#
+# Perform fake build to make a fixed-output derivation out of the dependencies required for build.
+# Afterwards build with ('maven.repo.local' must be writable so copy it out of nix store):
+#   mvn package --offline -Dmaven.repo.local=$(cp -dpR ${deps}/.m2 ./ && chmod +w -R .m2 && pwd)/.m2
+{ stdenv, maven }:
+
+{ src
+, sha256
+, nativeBuildInputs ? [ maven ]
+, mavenFlags ? ""
+, ...
+}@args:
+
+stdenv.mkDerivation ({
+  name = if args ? name then "${args.name}-maven-deps"
+  else if args ? pname && args ? version then "${args.pname}-${args.version}-maven-deps"
+  else "maven-deps";
+
+  inherit src nativeBuildInputs;
+
+  buildPhase = ''
+    while mvn package -Dmaven.repo.local=$out/.m2 ${mavenFlags} -Dmaven.wagon.rto=5000; [ $? = 1 ]; do
+      echo "timeout, restart maven to continue downloading"
+    done
+  '';
+  # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+  installPhase = ''find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete'';
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = sha256;
+} // (removeAttrs args ["name" "pname" "version"]))
diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
index 74a88caeb7c0..2fdad5b1568d 100644
--- a/pkgs/development/tools/global-platform-pro/default.nix
+++ b/pkgs/development/tools/global-platform-pro/default.nix
@@ -1,6 +1,5 @@
-{ stdenv, fetchFromGitHub, jdk, maven, makeWrapper, jre_headless, pcsclite }:
+{ stdenv, fetchFromGitHub, fetchMavenDeps, jdk, maven, makeWrapper, jre_headless, pcsclite }:
 
-# TODO: This is quite a bit of duplicated logic with gephi. Factor it out?
 stdenv.mkDerivation rec {
   pname = "global-platform-pro";
   version = "18.09.14";
@@ -13,25 +12,9 @@ stdenv.mkDerivation rec {
     sha256 = "1vws6cbgm3mrwc2xz9j1y262vw21x3hjc9m7rqc4hn3m7gjpwsvg";
   };
 
-  deps = stdenv.mkDerivation {
-    name = "${pname}-${version}-deps";
-    inherit src;
-    nativeBuildInputs = [ jdk maven ];
-    installPhase = ''
-      # Download the dependencies
-      while ! mvn package "-Dmaven.repo.local=$out/.m2" -Dmaven.wagon.rto=5000; do
-        echo "timeout, restart maven to continue downloading"
-      done
-
-      # And keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files
-      # with lastModified timestamps inside
-      find "$out/.m2" -type f \
-        -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' \
-        -delete
-    '';
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = "1qwgvz6l5wia8q5824c9f3iwyapfskljhqf1z09fw6jjj1jy3b15";
+  deps = fetchMavenDeps {
+    inherit pname version src;
+    sha256 = "1qwgvz6l5wia8q5824c9f3iwyapfskljhqf1z09fw6jjj1jy3b15";
   };
 
   nativeBuildInputs = [ jdk maven makeWrapper ];
diff --git a/pkgs/servers/exhibitor/default.nix b/pkgs/servers/exhibitor/default.nix
index 1e05c856ab5e..f39ff479010a 100644
--- a/pkgs/servers/exhibitor/default.nix
+++ b/pkgs/servers/exhibitor/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, maven, jdk, makeWrapper, stdenv, ... }:
+{ fetchFromGitHub, fetchMavenDeps, maven, jdk, makeWrapper, stdenv, ... }:
 stdenv.mkDerivation rec {
   pname = "exhibitor";
   version = "1.5.6";
@@ -9,21 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "07vikhkldxy51jbpy3jgva6wz75jksch6bjd6dqkagfgqd6baw45";
     rev = "5fcdb411d06e8638c2380f7acb72a8a6909739cd";
   };
-  mavenDependenciesSha256 = "00r69n9hwvrn5cbhxklx7w00sjmqvcxs7gvhbm150ggy7bc865qv";
-  # This is adapted from https://github.com/volth/nixpkgs/blob/6aa470dfd57cae46758b62010a93c5ff115215d7/pkgs/applications/networking/cluster/hadoop/default.nix#L20-L32
-  fetchedMavenDeps = stdenv.mkDerivation {
-    name = "exhibitor-${version}-maven-deps";
-    inherit src nativeBuildInputs;
-    buildPhase = ''
-      cd ${pomFileDir};
-      while timeout --kill-after=21m 20m mvn package -Dmaven.repo.local=$out/.m2; [ $? = 124 ]; do
-        echo "maven hangs while downloading :("
-      done
-    '';
-    installPhase = ''find $out/.m2 -type f \! -regex '.+\(pom\|jar\|xml\|sha1\)' -delete''; # delete files with lastModified timestamps inside
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = mavenDependenciesSha256;
+
+  fetchedMavenDeps = fetchMavenDeps {
+    inherit pname version src nativeBuildInputs;
+    configurePhase = "cd ${pomFileDir}";
+    sha256 = "00r69n9hwvrn5cbhxklx7w00sjmqvcxs7gvhbm150ggy7bc865qv";
   };
 
   # The purpose of this is to fetch the jar file out of public Maven and use Maven
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0d40f91b1d..4892e194a157 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -276,6 +276,8 @@ in
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
+  fetchMavenDeps = callPackage ../build-support/fetch-maven-deps.nix { };
+
   prefer-remote-fetch = import ../build-support/prefer-remote-fetch;
 
   global-platform-pro = callPackage ../development/tools/global-platform-pro/default.nix { };
