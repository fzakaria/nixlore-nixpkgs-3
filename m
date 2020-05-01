From: "GTrunSec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeek: enable zeekctl and fix zeekctl patch
Date: Fri, 01 May 2020 19:38:28 +0000
Message-ID: <86494.patch.2d3aa7227de1@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494/commits/2d3aa7227de1dddf97f6cf7533020a9c366516d0
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/zeek/default.nix           | 38 +++++++++++++++++--
 .../networking/ids/zeek/install_plugin.nix    | 37 ++++++++++++++++++
 .../networking/ids/zeek/plugin.nix            | 36 ++++++++++++++++++
 .../networking/ids/zeek/script.nix            |  3 ++
 .../networking/ids/zeek/zeek-plugins.json     | 22 +++++++++++
 5 files changed, 132 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/networking/ids/zeek/install_plugin.nix
 create mode 100644 pkgs/applications/networking/ids/zeek/plugin.nix
 create mode 100644 pkgs/applications/networking/ids/zeek/zeek-plugins.json

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index a6189da7ee3e..4c201d153315 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -15,26 +15,50 @@
 , gettext
 , fetchpatch
 , coreutils
+## zeek plugin dep
+, caf, rdkafka, postgresql, libnghttp2, brotli
+, callPackage
+, PostgresqlPlugin ? false
+, Http2Plugin ? false
+, KafkaPlugin ? false
+, zeekctl ? true
 }:
 let
   preConfigure = (import ./script.nix {inherit coreutils;});
-in
-stdenv.mkDerivation rec {
+
   pname = "zeek";
   version = "3.2.1";
 
+  confdir = "/var/lib/${pname}";
+
+  plugin = callPackage ./plugin.nix {
+    inherit zeekctl confdir
+      rdkafka postgresql  PostgresqlPlugin KafkaPlugin Http2Plugin;
+  };
+in
+stdenv.mkDerivation rec {
+  inherit pname version;
+
   src = fetchurl {
     url = "https://download.zeek.org/zeek-${version}.tar.gz";
     sha256 = "0rybs79h0sq12vsayah8dixqac404z84rlvqynvzf3dh2lwcgg0y";
   };
 
   nativeBuildInputs = [ cmake flex bison file ];
-  buildInputs = [ openssl libpcap zlib curl libmaxminddb gperftools python swig ]
-    ++ stdenv.lib.optionals stdenv.isDarwin [ gettext ];
+  buildInputs = [ openssl libpcap zlib curl libmaxminddb gperftools python swig caf ]
+                ++ stdenv.lib.optionals KafkaPlugin
+                  [ rdkafka ]
+                ++ stdenv.lib.optionals PostgresqlPlugin
+                  [ postgresql ]
+                ++ stdenv.lib.optionals Http2Plugin
+                  [ libnghttp2 brotli ] ++
+                stdenv.lib.optionals stdenv.isDarwin [ gettext ];
 
   #see issue https://github.com/zeek/zeek/issues/804 to modify hardlinking duplicate files.
   inherit preConfigure;
 
+  ZEEK_DIST = "${placeholder "out"}";
+
   enableParallelBuilding = true;
 
   patches = stdenv.lib.optionals stdenv.cc.isClang [
@@ -51,8 +75,14 @@ stdenv.mkDerivation rec {
     "-DPY_MOD_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
     "-DENABLE_PERFTOOLS=true"
     "-DINSTALL_AUX_TOOLS=true"
+    "-DINSTALL_ZEEKCTL=true"
+    "-DZEEK_ETC_INSTALL_DIR=${placeholder "out"}/etc"
+    "-DENABLE_PERFTOOLS=true"
+    "-DCAF_ROOT_DIR=${caf}"
   ];
 
+  inherit (plugin) postFixup;
+
   meta = with stdenv.lib; {
     description = "Powerful network analysis framework much different from a typical IDS";
     homepage = "https://www.zeek.org";
diff --git a/pkgs/applications/networking/ids/zeek/install_plugin.nix b/pkgs/applications/networking/ids/zeek/install_plugin.nix
new file mode 100644
index 000000000000..c6832b880ed4
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek/install_plugin.nix
@@ -0,0 +1,37 @@
+{}:
+''
+
+install_plugin(){
+    name=$1
+    path=$2
+    mkdir -p /build/$1
+    cp -r $2/* /build/$1/
+    cd /build/$name/
+
+    if [ $name == 'metron-bro-plugin-kafka' ] || [ $name == 'sasd' ]; then
+        export PATH="$out/bin:$PATH"
+        ./configure
+         make -j $NIX_BUILD_CORES && make install
+    fi
+
+    if [ $name == 'zeek-plugin-ikev2' ]; then
+        ./configure --bro-dist=$ZEEK_SRC
+         make -j $NIX_BUILD_CORES && make install
+    fi
+
+    if [ $name == 'zeek-community-id' ]; then
+       ./configure --zeek-dist=$ZEEK_SRC
+        cd build
+        make -j $NIX_BUILD_CORES && make install
+    fi
+
+    if [ $name == 'zeek-postgresql' ] || [ $name == 'bro-http2' ]; then
+       ./configure --zeek-dist=$ZEEK_SRC
+        make -j $NIX_BUILD_CORES && make install
+    fi
+
+}
+
+install_plugin $1 $2
+
+''
diff --git a/pkgs/applications/networking/ids/zeek/plugin.nix b/pkgs/applications/networking/ids/zeek/plugin.nix
new file mode 100644
index 000000000000..b228613c3210
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek/plugin.nix
@@ -0,0 +1,36 @@
+{ fetchFromGitHub, writeScript, postgresql, rdkafka, confdir, PostgresqlPlugin, KafkaPlugin, zeekctl, Http2Plugin }:
+
+rec {
+  install_plugin = writeScript "install_plugin" (import ./install_plugin.nix { });
+  zeek-postgresql = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./zeek-plugins.json)).zeek-postgresql;
+  metron-bro-plugin-kafka = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./zeek-plugins.json)).metron-bro-plugin-kafka;
+  bro-http2 = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./zeek-plugins.json)).bro-http2;
+
+  postFixup =  (if zeekctl then ''
+         substituteInPlace $out/etc/zeekctl.cfg \
+         --replace "CfgDir = $out/etc" "CfgDir = ${confdir}/etc" \
+         --replace "SpoolDir = $out/spool" "SpoolDir = ${confdir}/spool" \
+         --replace "LogDir = $out/logs" "LogDir = ${confdir}/logs"
+
+
+         echo "scriptsdir = ${confdir}/scripts" >> $out/etc/zeekctl.cfg
+         echo "helperdir = ${confdir}/scripts/helpers" >> $out/etc/zeekctl.cfg
+         echo "postprocdir = ${confdir}/scripts/postprocessors" >> $out/etc/zeekctl.cfg
+         echo "sitepolicypath = ${confdir}/policy" >> $out/etc/zeekctl.cfg
+
+         ## default disable sendmail
+         echo "sendmail=" >> $out/etc/zeekctl.cfg
+         '' else "") +
+  (if Http2Plugin then ''
+       ##INSTALL ZEEK Plugins
+       bash ${install_plugin} bro-http2 ${bro-http2}
+         '' else "") +
+
+  (if KafkaPlugin then ''
+         ##INSTALL ZEEK Plugins
+       bash ${install_plugin} metron-bro-plugin-kafka ${metron-bro-plugin-kafka}
+         '' else "") +
+  (if PostgresqlPlugin then ''
+             bash ${install_plugin} zeek-postgresql ${zeek-postgresql}
+    '' else "");
+}
diff --git a/pkgs/applications/networking/ids/zeek/script.nix b/pkgs/applications/networking/ids/zeek/script.nix
index 4c8bbcf22c03..dda90e7757c5 100644
--- a/pkgs/applications/networking/ids/zeek/script.nix
+++ b/pkgs/applications/networking/ids/zeek/script.nix
@@ -5,6 +5,9 @@
    sed -i 's|/bin/cat|${coreutils}/bin/cat|' scripts/base/frameworks/notice/actions/pp-alarms.zeek
    sed -i 's|/bin/cat|${coreutils}/bin/cat|' scripts/base/frameworks/notice/main.zeek
 
+   substituteInPlace zeek-config.in --subst-var ZEEK_DIST
+   export ZEEK_SRC=$(pwd)
+
    sed -i "1i##! test dpd" $PWD/scripts/base/frameworks/dpd/__load__.zeek
    sed -i "1i##! test x509" $PWD/scripts/base/files/x509/__load__.zeek
    sed -i "1i##! test files-extract" $PWD/scripts/base/files/extract/__load__.zeek
diff --git a/pkgs/applications/networking/ids/zeek/zeek-plugins.json b/pkgs/applications/networking/ids/zeek/zeek-plugins.json
new file mode 100644
index 000000000000..bee11a536d09
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek/zeek-plugins.json
@@ -0,0 +1,22 @@
+{
+    "zeek-postgresql": {
+        "owner": "0xxon",
+        "repo": "zeek-postgresql",
+        "rev": "fb72b41140094ec8795cd7aaecbb3997c28ff202",
+        "sha256": "1r6nxxkpcb8d8mxm5nafvaixclll1xfslnzqhadl89kzvy4z6z00"
+    },
+
+    "bro-http2": {
+        "owner": "MITRECND",
+        "repo": "bro-http2",
+        "rev": "5b160f38c1f7a46d858e8568ee3f9097e9c1c45f",
+        "sha256": "sha256-ta2Jk05Z3lrsfkAQsdPJEiBr/d7JSAYOy9NlVC32PJc="
+    },
+
+    "metron-bro-plugin-kafka": {
+        "owner": "apache",
+        "repo": "metron-bro-plugin-kafka",
+        "rev": "92b85e5e00cc2fd9023ea7f53466db6592eb6634",
+        "sha256": "sha256-F2jWQYEQIo/oLdaLkBlddjlnUk8LrD3+x2QBElvQYrI="
+    }
+}
