From: "Ante Salinovic" <ante.salinovic@uptickhq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-platform: Rename confluent package and update to 5.2.1
Date: Fri, 24 May 2019 02:08:30 +0000
Message-ID: <61983.patch.f25550e84043@nixpkgs.nixlore.dev>
In-Reply-To: <61983@nixpkgs.nixlore.dev>
References: <61983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61983/commits/f25550e840438355a83b87f62f813fc7c03f71d9
X-GitHub-Login: nikuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Renamed confluent -> confluent-plaform
* Added longer description to search index by Apache Kafka term
* Upgraded to 5.2.1 version of the platform
---
 pkgs/servers/confluent-platform/default.nix | 46 +++++++++++++++++++
 pkgs/servers/confluent/default.nix          | 49 ---------------------
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 47 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/servers/confluent-platform/default.nix
 delete mode 100644 pkgs/servers/confluent/default.nix

diff --git a/pkgs/servers/confluent-platform/default.nix b/pkgs/servers/confluent-platform/default.nix
new file mode 100644
index 000000000000..349502289207
--- /dev/null
+++ b/pkgs/servers/confluent-platform/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, lib, fetchurl, jre, makeWrapper, bash, gnused }:
+
+let 
+  scalaVersion = "2.12"; 
+in
+stdenv.mkDerivation rec {
+  name = "confluent-platform-${version}";
+  version = "5.2.1";
+
+  src = fetchurl {
+    url = "http://packages.confluent.io/archive/${lib.versions.majorMinor version}/confluent-${version}-${scalaVersion}.tar.gz";
+    sha256 = "11fdcc557aca782e87352ed6e655c37c71fb7b3a003796ee956970b01dedbbb1";
+  };
+
+  buildInputs = [ jre makeWrapper bash ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R bin etc share src $out
+    rm -rf $out/bin/windows
+
+    patchShebangs $out/bin
+
+    # allow us the specify logging directory using env
+    substituteInPlace $out/bin/kafka-run-class \
+      --replace 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
+
+    substituteInPlace $out/bin/ksql-run-class \
+      --replace 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
+
+    for p in $out/bin\/*; do
+      wrapProgram $p \
+        --set JAVA_HOME "${jre}" \
+        --set KAFKA_LOG_DIR "/tmp/apache-kafka-logs" \
+        --prefix PATH : "${bash}/bin:${gnused}/bin"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://www.confluent.io/;
+    description = "Confluent event streaming platform based on Apache Kafka";
+    license = licenses.asl20;
+    maintainers = [ maintainers.offline ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/confluent/default.nix b/pkgs/servers/confluent/default.nix
deleted file mode 100644
index dd42f38f62ab..000000000000
--- a/pkgs/servers/confluent/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ stdenv, lib, fetchurl, jre, makeWrapper, bash, gnused }:
-
-with lib;
-
-let
-  confluentVersion = "4.1.1";
-  scalaVersion = "2.11";
-  sha256 = "e00eb4c6c7445ad7a43c9cd237778d1cd184322aebf5ff64a8e9806ba2cc27aa";
-in stdenv.mkDerivation rec {
-  name = "confluent-${version}";
-  version = "${confluentVersion}-${scalaVersion}";
-
-  src = fetchurl {
-    url = "http://packages.confluent.io/archive/${versions.majorMinor confluentVersion}/confluent-oss-${version}.tar.gz";
-    inherit sha256;
-  };
-
-  buildInputs = [ jre makeWrapper bash ];
-
-  installPhase = ''
-    mkdir -p $out
-    cp -R bin etc share src $out
-    rm -rf $out/bin/windows
-
-    patchShebangs $out/bin
-
-    # allow us the specify logging directory using env
-    substituteInPlace $out/bin/kafka-run-class \
-      --replace 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
-
-    substituteInPlace $out/bin/ksql-run-class \
-      --replace 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
-
-    for p in $out/bin\/*; do
-      wrapProgram $p \
-        --set JAVA_HOME "${jre}" \
-        --set KAFKA_LOG_DIR "/tmp/apache-kafka-logs" \
-        --prefix PATH : "${bash}/bin:${gnused}/bin"
-    done
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://www.confluent.io/;
-    description = "Confluent platform";
-    license = licenses.asl20;
-    maintainers = [ maintainers.offline ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b76d509ea1a..f83998937bd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8944,7 +8944,7 @@ in
 
   corundum = callPackage ../development/tools/corundum { };
 
-  confluent = callPackage ../servers/confluent {};
+  confluent-platform = callPackage ../servers/confluent-platform {};
 
   ctags = callPackage ../development/tools/misc/ctags { };
 
