From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.elasticsearch-dsl_5: init at 5.4.0
Date: Tue, 29 May 2018 11:30:20 +0000
Message-ID: <41201.patch.9f63143aea9f@nixpkgs.nixlore.dev>
In-Reply-To: <41201@nixpkgs.nixlore.dev>
References: <41201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41201/commits/9f63143aea9f93ac1669c5670ef585459f7b819e
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elasticsearch-dsl/5.x.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/elasticsearch-dsl/5.x.nix

diff --git a/pkgs/development/python-modules/elasticsearch-dsl/5.x.nix b/pkgs/development/python-modules/elasticsearch-dsl/5.x.nix
new file mode 100644
index 000000000000..8e64a87ed580
--- /dev/null
+++ b/pkgs/development/python-modules/elasticsearch-dsl/5.x.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, elasticsearch_5
+, ipaddress
+, python-dateutil
+, pytz
+}:
+
+buildPythonPackage rec {
+  pname = "elasticsearch-dsl";
+  version = "5.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1a0vn3zk94d0pcrn0smq5s1bi9bvdjchsidwf34fnzax11kn9vyb";
+  };
+
+  propagatedBuildInputs = [ elasticsearch_5 python-dateutil pytz ] ++ stdenv.lib.optional (!isPy3k) ipaddress;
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
index 478a5218912a..23fc9bf394ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2272,6 +2272,7 @@ in {
   elasticsearch_6 = callPackage ../development/python-modules/elasticsearch/6.x.nix { };
   elasticsearch = self.elasticsearch_6;
 
+  elasticsearch-dsl_5 = callPackage ../development/python-modules/elasticsearch-dsl/5.x.nix { };
   elasticsearch-dsl_6 = callPackage ../development/python-modules/elasticsearch-dsl/6.x.nix { };
   elasticsearch-dsl = self.elasticsearch-dsl_6;
   elasticsearchdsl = self.elasticsearch-dsl; # alias
