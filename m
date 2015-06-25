From: "Andrew Murray" <andrew@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] add grobid packages
Date: Thu, 25 Jun 2015 03:50:51 +0000
Message-ID: <8495.patch.b5d07bf9d9c3@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/b5d07bf9d9c37e3ba5d2f1602a9264565a3c5e4c
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/ai2/grobid-home/default.nix           | 36 ++++++++++++++
 pkgs/ai2/grobid-home/grobid.properties.nix | 57 ++++++++++++++++++++++
 pkgs/ai2/grobid-native-libs/default.nix    | 23 +++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 4 files changed, 118 insertions(+)
 create mode 100644 pkgs/ai2/grobid-home/default.nix
 create mode 100644 pkgs/ai2/grobid-home/grobid.properties.nix
 create mode 100644 pkgs/ai2/grobid-native-libs/default.nix

diff --git a/pkgs/ai2/grobid-home/default.nix b/pkgs/ai2/grobid-home/default.nix
new file mode 100644
index 000000000000..03f2eb11acd9
--- /dev/null
+++ b/pkgs/ai2/grobid-home/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, unzip, writeText, bash, pdf2xml, xpdf, libxml2,  makeWrapper, grobid-native-libs }:
+let
+  grobidProperties = writeText "grobid.properties" (import ./grobid.properties.nix {
+    grobidTempPath = "/tmp/grobid";
+    grobidNativeLibsPath = "${grobid-native-libs}";
+    pdf2xmlMemoryLimitMb = 2048;
+  });
+in
+stdenv.mkDerivation rec {
+  name = "grobid-home-${version}";
+  version = "2015-04-29";
+  src = fetchurl {
+    url = "https://github.com/allenai/grobid/zipball/${version}";
+    sha256 = "06n44zjw9bdjpg37v6907hfixdl5j6lkdvff0l4fc4a1k63my4zf";
+    name = "grobid-src-${version}.zip";
+  };
+
+  buildInputs = [unzip bash makeWrapper pdf2xml];
+  
+  installPhase = ''
+    mkdir -p $out
+    rm -rf ./grobid-home/lib
+    mv ./grobid-home/* $out
+    
+    cp ${grobidProperties} $out/config/grobid.properties
+
+    rm -rf $out/pdf2xml/*
+    mkdir $out/pdf2xml/lin-64
+    cp -R ${pdf2xml}/bin/* $out/pdf2xml/lin-64
+   '';
+  
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/allenai/grobid";
+    description = "the allenai grobid home";
+  };
+}
diff --git a/pkgs/ai2/grobid-home/grobid.properties.nix b/pkgs/ai2/grobid-home/grobid.properties.nix
new file mode 100644
index 000000000000..26da0977fb8b
--- /dev/null
+++ b/pkgs/ai2/grobid-home/grobid.properties.nix
@@ -0,0 +1,57 @@
+{ grobidTempPath, grobidNativeLibsPath, pdf2xmlMemoryLimitMb }:
+''
+#-------------------- start: directories --------------------
+# properties of where to find directories necessary for Grobid
+# EACH KEY REFERENCING A PATH HAS TO ENDS WITH ".path"
+grobid.resource.path= ./resources
+grobid.temp.path=${grobidTempPath}
+grobid.bin.path= ./bin
+#path to folder containing native libraries of 3rd parties
+grobid.nativelibrary.path= ${grobidNativeLibsPath}
+grobid.3rdparty.pdf2xml.path= ./pdf2xml
+grobid.3rdparty.pdf2xml.memory.limit.mb=${toString pdf2xmlMemoryLimitMb}
+#-------------------------------------------------------
+
+#-------------------- start: crossref --------------------
+#properties to define the account for using crossref (see http://www.crossref.org/)
+grobid.crossref_id=id
+grobid.crossref_pw=pw
+grobid.crossref_host=doi.crossref.org/servlet
+grobid.crossref_port=80
+#-------------------------------------------------------
+
+#-------------------- start: proxy --------------------
+#proxy to be used for external call to the crossref service ("null" when no proxy)
+grobid.proxy_host=null
+grobid.proxy_port=null
+#------------------------------------------------------
+
+#-------------------- start: mySQL --------------------
+#properties for connection to mySQL for caching Crossref service calls
+grobid.mysql_host=localhost
+grobid.mysql_port=3306
+grobid.mysql_username=root
+grobid.mysql_passwd=root
+grobid.mysql_db_name=crossref
+#------------------------------------------------------
+
+#-------------------- start: runtime --------------------
+grobid.crf.engine=wapiti
+#grobid.crf.engine=crfpp
+
+#number of threads for training the crfpp models
+grobid.nb_threads=1
+#property for using or not the language identifier (true|false)
+grobid.use_language_id=true
+grobid.language_detector_factory=org.grobid.core.lang.impl.CybozuLanguageDetectorFactory
+#determines if properties like the firstnames, lastnames country codes and dictionaries are supposed to be read from $GROBID_HOME path or not (possible values (true|false) dafault is false)
+grobid.resources.inHome=true
+#------------------------------------------------------
+
+#------------------- start: pooling -------------------
+# Maximum parallel connections allowed
+org.grobid.max.connections=10
+# Maximum time wait to get a connection when the pool is full (in seconds)
+org.grobid.pool.max.wait=1
+#-------------------------------------------------------
+''
diff --git a/pkgs/ai2/grobid-native-libs/default.nix b/pkgs/ai2/grobid-native-libs/default.nix
new file mode 100644
index 000000000000..8cc525681f6f
--- /dev/null
+++ b/pkgs/ai2/grobid-native-libs/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, unzip, writeText, bash, pdf2xml, xpdf, libxml2,  makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "grobid-native-libs-${version}";
+  version = "2015-04-29";
+  src = fetchurl {
+    url = "https://github.com/allenai/grobid/zipball/${version}";
+    sha256 = "06n44zjw9bdjpg37v6907hfixdl5j6lkdvff0l4fc4a1k63my4zf";
+    name = "grobid-src-${version}.zip";
+  };
+
+  buildInputs = [unzip bash makeWrapper pdf2xml];
+  
+  installPhase = ''
+    mkdir -p $out
+    mv ./grobid-home/lib/* $out
+   '';
+  
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/allenai/grobid";
+    description = "the allenai grobid native libs";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f68df2bd63bb..bf8c4904be0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13013,5 +13013,7 @@ let
 
   ### Custom packages.
   nodejs = callPackage ../ai2/nodejs {};
+  grobid-home = callPackage ../ai2/grobid-home {};
+  grobid-native-libs = callPackage ../ai2/grobid-native-libs {};
 
 }; in self; in pkgs
