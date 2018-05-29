From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.elasticsearch-dsl_6: 0.0.9 -> 6.1.0, move into 6.x.nix, add aliases
Date: Tue, 29 May 2018 11:30:18 +0000
Message-ID: <41201.patch.ee109c5def66@nixpkgs.nixlore.dev>
In-Reply-To: <41201@nixpkgs.nixlore.dev>
References: <41201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41201/commits/ee109c5def6696ccbdc0f536bee3a4b785e27260
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strip test dependencies, as they're broken anyways and require a local
instance of elasticsearch
---
 .../python-modules/elasticsearch-dsl/6.x.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 24 ++----------
 2 files changed, 40 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/python-modules/elasticsearch-dsl/6.x.nix

diff --git a/pkgs/development/python-modules/elasticsearch-dsl/6.x.nix b/pkgs/development/python-modules/elasticsearch-dsl/6.x.nix
new file mode 100644
index 000000000000..0ce03fed1f4e
--- /dev/null
+++ b/pkgs/development/python-modules/elasticsearch-dsl/6.x.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, elasticsearch_6
+, ipaddress
+, python-dateutil
+, pytz
+}:
+
+buildPythonPackage rec {
+  pname = "elasticsearch-dsl";
+  version = "6.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ckjpi1q12yyhdf371wqqhrs6jq8x2hhgbifg1ilcfp9i25a652i";
+  };
+
+  propagatedBuildInputs = [ elasticsearch_6 python-dateutil pytz ] ++ stdenv.lib.optional (!isPy3k) ipaddress;
+
+  # ImportError: No module named test_elasticsearch_dsl
+  # Tests require a local instance of elasticsearch
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "High level Python client for Elasticsearch";
+    longDescription = ''
+      Elasticsearch DSL is a high-level library whose aim is to help with
+      writing and running queries against Elasticsearch. It is built on top of
+      the official low-level client (elasticsearch-py).
+    '';
+    homepage = https://github.com/elasticsearch/elasticsearch-dsl-py;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ desiderius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a439768b4ad9..396b7fe93f13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2271,27 +2271,9 @@ in {
   elasticsearch_6 = callPackage ../development/python-modules/elasticsearch/6.x.nix { };
   elasticsearch = self.elasticsearch_6;
 
-  elasticsearchdsl = buildPythonPackage (rec {
-    name = "elasticsearch-dsl-0.0.9";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/e/elasticsearch-dsl/${name}.tar.gz";
-      sha256 = "1gdcdshk881vy18p0czcmbb3i4s5hl8llnfg6961b6x7jkvhihbj";
-    };
-
-    buildInputs = with self; [ covCore dateutil elasticsearch mock pytest pytestcov unittest2 urllib3 pytz ];
-
-    # ImportError: No module named test_elasticsearch_dsl
-    # Tests require a local instance of elasticsearch
-    doCheck = false;
-
-    meta = {
-      description = "Python client for Elasticsearch";
-      homepage = https://github.com/elasticsearch/elasticsearch-dsl-py;
-      license = licenses.asl20;
-      maintainers = with maintainers; [ desiderius ];
-    };
-  });
+  elasticsearch-dsl_6 = callPackage ../development/python-modules/elasticsearch-dsl/6.x.nix { };
+  elasticsearch-dsl = self.elasticsearch-dsl_6;
+  elasticsearchdsl = self.elasticsearch-dsl; # alias
 
   elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
 
