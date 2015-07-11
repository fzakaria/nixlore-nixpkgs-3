From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] predictionio: init at 0.9.3
Date: Sat, 11 Jul 2015 12:14:37 +0000
Message-ID: <8745.patch.d75b1a602106@nixpkgs.nixlore.dev>
In-Reply-To: <8745@nixpkgs.nixlore.dev>
References: <8745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8745/commits/d75b1a6021062bc9460461834fa457774a5815b1
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/predictionio/default.nix | 42 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100755 pkgs/servers/predictionio/default.nix

diff --git a/pkgs/servers/predictionio/default.nix b/pkgs/servers/predictionio/default.nix
new file mode 100755
index 000000000000..f31879f00e15
--- /dev/null
+++ b/pkgs/servers/predictionio/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, jdk, sbt, spark
+, hbaseSupport ? true, hbase
+, elasticsearchSupport ? true, elasticsearch
+, postgresqlSupport ? false, postgresql }:
+
+stdenv.mkDerivation rec {
+  name = pname + "-" + version;
+  pname = "PredictionIO";
+  version = "0.9.3";
+
+  src = fetchurl {
+    url = "https://d8k1yxp8elc6b.cloudfront.net/${name}.tar.gz";
+    sha256 = "01zjx936vkmsjp8wgxi1h1kj4zh8jjq8943dlg2h0a85yqkr2ydj";
+  };
+
+  buildInputs = with stdenv.lib; [ jdk spark sbt ]
+              ++ optional hbaseSupport [ hbase ]
+	      ++ optional elasticsearchSupport [ elasticsearch ]
+	      ++ optional postgresqlSupport [ postgresql ];
+
+  prePatch = ''
+    sed -i \
+      's,export PIO_CONF_DIR=.*,[ -z "$PIO_CONF_DIR" ] \&\& echo "PIO_CONF_DIR not set" \&\& exit 1,' \
+      bin/pio
+    patchShebangs .
+  '';
+
+  installPhase = ''
+    mkdir $out
+    rm sbt/sbt*
+    ln -s ${sbt}/bin/sbt sbt/sbt
+    mv * $out
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "http://prediction.io";
+    description = "An open-source machine learning server for developers and data scientists";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ edwtjo ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6ad36078546..c4c23e40babb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2655,6 +2655,8 @@ let
 
   pptp = callPackage ../tools/networking/pptp {};
 
+  predictionio = callPackage ../servers/predictionio { };
+
   prey-bash-client = callPackage ../tools/security/prey { };
 
   profile-cleaner = callPackage ../tools/misc/profile-cleaner { };
