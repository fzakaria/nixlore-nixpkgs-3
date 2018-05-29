From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.elasticsearch: alias to elasticsearch_6, move from default.nix to 6.x.nix
Date: Tue, 29 May 2018 11:30:16 +0000
Message-ID: <41201.patch.dfe3650924f9@nixpkgs.nixlore.dev>
In-Reply-To: <41201@nixpkgs.nixlore.dev>
References: <41201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41201/commits/dfe3650924f954484220f850f6f07320a5b95721
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elasticsearch/6.x.nix      | 29 +++++++++++++++++++
 .../python-modules/elasticsearch/default.nix  | 29 -------------------
 pkgs/top-level/python-packages.nix            |  3 +-
 3 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/python-modules/elasticsearch/6.x.nix
 delete mode 100644 pkgs/development/python-modules/elasticsearch/default.nix

diff --git a/pkgs/development/python-modules/elasticsearch/6.x.nix b/pkgs/development/python-modules/elasticsearch/6.x.nix
new file mode 100644
index 000000000000..502da4b1b604
--- /dev/null
+++ b/pkgs/development/python-modules/elasticsearch/6.x.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, fetchPypi
+, urllib3, requests
+, nosexcover, mock
+, stdenv
+}:
+
+buildPythonPackage (rec {
+  pname = "elasticsearch";
+  version = "6.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b106fa3e01750376a42f8a9882bd84d630fda58c7aba38b4fec797d11c0bd0a2";
+  };
+
+  # Check is disabled because running them destroy the content of the local cluster!
+  # https://github.com/elasticsearch/elasticsearch-py/tree/master/test_elasticsearch
+  doCheck = false;
+  propagatedBuildInputs = [ urllib3 requests ];
+  buildInputs = [ nosexcover mock ];
+
+  meta = with stdenv.lib; {
+    description = "Official low-level client for Elasticsearch";
+    homepage = https://github.com/elasticsearch/elasticsearch-py;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ desiderius ];
+  };
+})
diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
deleted file mode 100644
index 502da4b1b604..000000000000
--- a/pkgs/development/python-modules/elasticsearch/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ buildPythonPackage
-, fetchPypi
-, urllib3, requests
-, nosexcover, mock
-, stdenv
-}:
-
-buildPythonPackage (rec {
-  pname = "elasticsearch";
-  version = "6.2.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "b106fa3e01750376a42f8a9882bd84d630fda58c7aba38b4fec797d11c0bd0a2";
-  };
-
-  # Check is disabled because running them destroy the content of the local cluster!
-  # https://github.com/elasticsearch/elasticsearch-py/tree/master/test_elasticsearch
-  doCheck = false;
-  propagatedBuildInputs = [ urllib3 requests ];
-  buildInputs = [ nosexcover mock ];
-
-  meta = with stdenv.lib; {
-    description = "Official low-level client for Elasticsearch";
-    homepage = https://github.com/elasticsearch/elasticsearch-py;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ desiderius ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8402e184b78..a439768b4ad9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2268,7 +2268,8 @@ in {
 
   edward = callPackage ../development/python-modules/edward { };
 
-  elasticsearch = callPackage ../development/python-modules/elasticsearch { };
+  elasticsearch_6 = callPackage ../development/python-modules/elasticsearch/6.x.nix { };
+  elasticsearch = self.elasticsearch_6;
 
   elasticsearchdsl = buildPythonPackage (rec {
     name = "elasticsearch-dsl-0.0.9";
