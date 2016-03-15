From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cassandra: reorganize packages and improvements
Date: Tue, 15 Mar 2016 20:12:32 +0000
Message-ID: <13940.patch.03e6d0c5fdfa@nixpkgs.nixlore.dev>
In-Reply-To: <13940@nixpkgs.nixlore.dev>
References: <13940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13940/commits/03e6d0c5fdfab3babe693d2fe8c7fbf3d6146035
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove unsupported versions
- add 3.0.4
- extract common parts into function
---
 pkgs/servers/nosql/cassandra/1.2.nix     | 52 ----------------------
 pkgs/servers/nosql/cassandra/2.0.nix     | 52 ----------------------
 pkgs/servers/nosql/cassandra/2.1.nix     | 52 ----------------------
 pkgs/servers/nosql/cassandra/default.nix | 56 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          | 10 +++--
 5 files changed, 62 insertions(+), 160 deletions(-)
 delete mode 100644 pkgs/servers/nosql/cassandra/1.2.nix
 delete mode 100644 pkgs/servers/nosql/cassandra/2.0.nix
 delete mode 100644 pkgs/servers/nosql/cassandra/2.1.nix
 create mode 100644 pkgs/servers/nosql/cassandra/default.nix

diff --git a/pkgs/servers/nosql/cassandra/1.2.nix b/pkgs/servers/nosql/cassandra/1.2.nix
deleted file mode 100644
index 8380a21b2cac..000000000000
--- a/pkgs/servers/nosql/cassandra/1.2.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv
-, fetchurl
-, jre
-, python
-, makeWrapper
-, gawk
-, bash
-, getopt
-, procps
-}:
-
-let
-
-  version = "1.2.19";
-  sha256 = "0zkq3ggpk8ra2siar43vmrn6lmvn902p1g2lrgb46ak1vii6w30w";
-
-in
-
-stdenv.mkDerivation rec {
-  name = "cassandra-${version}";
-
-  src = fetchurl {
-    inherit sha256;
-    url = "mirror://apache/cassandra/${version}/apache-${name}-bin.tar.gz";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir $out
-    mv * $out
-
-    for cmd in cassandra nodetool sstablekeys sstableloader sstableupgrade
-      do wrapProgram $out/bin/$cmd \
-        --set JAVA_HOME ${jre} \
-        --prefix PATH : ${bash}/bin \
-        --prefix PATH : ${getopt}/bin \
-        --prefix PATH : ${gawk}/bin \
-        --prefix PATH : ${procps}/bin
-    done
-
-    wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
-    '';
-
-  meta = with stdenv.lib; {
-    homepage = http://cassandra.apache.org/;
-    description = "A massively scalable open source NoSQL database";
-    platforms = platforms.all;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ bcarrell ];
-  };
-}
diff --git a/pkgs/servers/nosql/cassandra/2.0.nix b/pkgs/servers/nosql/cassandra/2.0.nix
deleted file mode 100644
index 026ae476691d..000000000000
--- a/pkgs/servers/nosql/cassandra/2.0.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv
-, fetchurl
-, jre
-, python
-, makeWrapper
-, gawk
-, bash
-, getopt
-, procps
-}:
-
-let
-
-  version = "2.0.16";
-  sha256 = "1fpvgmakmxy1lnygccpc32q53pa36bwy0lqdvb6hsifkxymdw8y5";
-
-in
-
-stdenv.mkDerivation rec {
-  name = "cassandra-${version}";
-
-  src = fetchurl {
-    inherit sha256;
-    url = "mirror://apache/cassandra/${version}/apache-${name}-bin.tar.gz";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir $out
-    mv * $out
-
-    for cmd in cassandra nodetool sstablekeys sstableloader sstableupgrade
-      do wrapProgram $out/bin/$cmd \
-        --set JAVA_HOME ${jre} \
-        --prefix PATH : ${bash}/bin \
-        --prefix PATH : ${getopt}/bin \
-        --prefix PATH : ${gawk}/bin \
-        --prefix PATH : ${procps}/bin
-    done
-
-    wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
-    '';
-
-  meta = with stdenv.lib; {
-    homepage = http://cassandra.apache.org/;
-    description = "A massively scalable open source NoSQL database";
-    platforms = platforms.all;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nckx rushmorem ];
-  };
-}
diff --git a/pkgs/servers/nosql/cassandra/2.1.nix b/pkgs/servers/nosql/cassandra/2.1.nix
deleted file mode 100644
index d0f70a554f7e..000000000000
--- a/pkgs/servers/nosql/cassandra/2.1.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv
-, fetchurl
-, jre
-, python
-, makeWrapper
-, gawk
-, bash
-, getopt
-, procps
-}:
-
-let
-
-  version = "2.1.13";
-  sha256 = "09b3vf5jsv70xlfimj30v8l1zw7c5xdgpw5fpmn6jh8n3gigybqh";
-
-in
-
-stdenv.mkDerivation rec {
-  name = "cassandra-${version}";
-
-  src = fetchurl {
-    inherit sha256;
-    url = "mirror://apache/cassandra/${version}/apache-${name}-bin.tar.gz";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir $out
-    mv * $out
-
-    for cmd in cassandra nodetool sstablekeys sstableloader sstableupgrade
-      do wrapProgram $out/bin/$cmd \
-        --set JAVA_HOME ${jre} \
-        --prefix PATH : ${bash}/bin \
-        --prefix PATH : ${getopt}/bin \
-        --prefix PATH : ${gawk}/bin \
-        --prefix PATH : ${procps}/bin
-    done
-
-    wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
-    '';
-
-  meta = with stdenv.lib; {
-    homepage = http://cassandra.apache.org/;
-    description = "A massively scalable open source NoSQL database";
-    platforms = platforms.all;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nckx rushmorem ];
-  };
-}
diff --git a/pkgs/servers/nosql/cassandra/default.nix b/pkgs/servers/nosql/cassandra/default.nix
new file mode 100644
index 000000000000..233fd55e0b80
--- /dev/null
+++ b/pkgs/servers/nosql/cassandra/default.nix
@@ -0,0 +1,56 @@
+{ stdenv , fetchurl , jre , python , makeWrapper , gawk , bash , getopt , procps}:
+
+let
+
+  common = { version, sha256 }: stdenv.mkDerivation (rec {
+    name = "cassandra-${version}";
+
+    src = fetchurl {
+      url = "mirror://apache/cassandra/${version}/apache-${name}-bin.tar.gz";
+      inherit sha256;
+    };
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      mkdir $out
+      mv * $out
+
+      for cmd in cassandra nodetool sstable*
+        do wrapProgram $out/bin/$cmd \
+          --set JAVA_HOME ${jre} \
+          --prefix PATH : ${bash}/bin \
+          --prefix PATH : ${getopt}/bin \
+          --prefix PATH : ${gawk}/bin \
+          --prefix PATH : ${procps}/bin
+      done
+
+      wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
+      '';
+
+    meta = with stdenv.lib; {
+      homepage = http://cassandra.apache.org/;
+      description = "A massively scalable open source NoSQL database";
+      platforms = platforms.all;
+      license = licenses.asl20;
+      maintainers = with maintainers; [ nckx rushmorem markus1189 ];
+    };
+  });
+
+in {
+
+ cassandra_2_1 = common {
+    version = "2.1.13";
+    sha256 = "09b3vf5jsv70xlfimj30v8l1zw7c5xdgpw5fpmn6jh8n3gigybqh";
+  };
+
+  cassandra_2_2 = common {
+    version = "2.2.5";
+    sha256 = "07sg2qz5d18cn92klv2212ck32gmw2jsfwvsz3av2gsls142978l";
+  };
+
+  cassandra_3_0 = common {
+    version = "3.0.4";
+    sha256 = "1l2aw94zrygimklw9a523jfcv73gq5zdz3azrp1rwq7n2anjl3k2";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b85650072b8c..51c0a2794904 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9474,10 +9474,12 @@ in
 
   cadvisor = callPackage ../servers/monitoring/cadvisor { };
 
-  cassandra_1_2 = callPackage ../servers/nosql/cassandra/1.2.nix { };
-  cassandra_2_0 = callPackage ../servers/nosql/cassandra/2.0.nix { };
-  cassandra_2_1 = callPackage ../servers/nosql/cassandra/2.1.nix { };
-  cassandra = cassandra_2_1;
+  cassandra = cassandra_2_2;
+
+  inherit (callPackages ../servers/nosql/cassandra { })
+    cassandra_2_1
+    cassandra_2_2
+    cassandra_3_0;
 
   apache-jena = callPackage ../servers/nosql/apache-jena/binary.nix {
     java = jdk;
