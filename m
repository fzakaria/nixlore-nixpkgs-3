From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.elasticsearch: 1.9.0 -> 2.4.1
Date: Sun, 14 May 2017 20:40:43 +0000
Message-ID: <25786.patch.4b4afe06a7f7@nixpkgs.nixlore.dev>
In-Reply-To: <25786@nixpkgs.nixlore.dev>
References: <25786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25786/commits/4b4afe06a7f7433f7cdcfacd1320fdb90e90314f
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the latest version of pythonPackages.pyelasticsearch requires
pythonPackages.elasticsearch < 2, we preserve the old version.
---
 .../python-modules/elasticsearch/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++--
 2 files changed, 27 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/elasticsearch/default.nix

diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
new file mode 100644
index 000000000000..908b03cc0b8e
--- /dev/null
+++ b/pkgs/development/python-modules/elasticsearch/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, urllib3
+}:
+
+buildPythonPackage rec {
+  pname = "elasticsearch";
+  version = "2.4.1";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fead47ebfcaabd1c53dbfc21403eb99ac207eef76de8002fe11a1c8ec9589ce2";
+  };
+
+  # Tests are not distributed
+  doCheck = false;
+
+  propagatedBuildInputs = [ urllib3 ];
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/elastic/elasticsearch-py";
+    license = licenses.asl20;
+    description = "Python client for Elasticsearch";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db52731f0b23..589e2142284e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6418,7 +6418,7 @@ in {
 
   edward = callPackage ../development/python-modules/edward { };
 
-  elasticsearch = buildPythonPackage (rec {
+  elasticsearch_1 = buildPythonPackage (rec {
     name = "elasticsearch-1.9.0";
 
     src = pkgs.fetchurl {
@@ -6440,6 +6440,7 @@ in {
     };
   });
 
+  elasticsearch = callPackage ../development/python-modules/elasticsearch{ };
 
   elasticsearchdsl = buildPythonPackage (rec {
     name = "elasticsearch-dsl-0.0.9";
@@ -19588,7 +19589,7 @@ in {
 
     # Tests require a local instance of elasticsearch
     doCheck = false;
-    propagatedBuildInputs = with self; [ elasticsearch six simplejson certifi ];
+    propagatedBuildInputs = with self; [ elasticsearch_1 six simplejson certifi ];
     buildInputs = with self; [ nose mock ];
 
     meta = {
