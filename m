From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.elasticsearch_5: init at 5.5.2
Date: Tue, 29 May 2018 11:30:19 +0000
Message-ID: <41201.patch.7386db777943@nixpkgs.nixlore.dev>
In-Reply-To: <41201@nixpkgs.nixlore.dev>
References: <41201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41201/commits/7386db77794375bcadfde1139877f3bb364c2fb9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elasticsearch/5.x.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/elasticsearch/5.x.nix

diff --git a/pkgs/development/python-modules/elasticsearch/5.x.nix b/pkgs/development/python-modules/elasticsearch/5.x.nix
new file mode 100644
index 000000000000..a27a20036231
--- /dev/null
+++ b/pkgs/development/python-modules/elasticsearch/5.x.nix
@@ -0,0 +1,27 @@
+{ buildPythonPackage
+, fetchPypi
+, urllib3, requests
+, stdenv
+}:
+
+buildPythonPackage (rec {
+  pname = "elasticsearch";
+  version = "5.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0kx9p1mpg8q71b1r0qr2j966anm3as04afl92ybd02ps6c6f6fc5";
+  };
+  propagatedBuildInputs = [ urllib3 requests ];
+
+  # Check is disabled because running them destroy the content of the local cluster!
+  # https://github.com/elasticsearch/elasticsearch-py/tree/master/test_elasticsearch
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Official low-level client for Elasticsearch";
+    homepage = https://github.com/elasticsearch/elasticsearch-py;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ desiderius ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 396b7fe93f13..478a5218912a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2268,6 +2268,7 @@ in {
 
   edward = callPackage ../development/python-modules/edward { };
 
+  elasticsearch_5 = callPackage ../development/python-modules/elasticsearch/5.x.nix { };
   elasticsearch_6 = callPackage ../development/python-modules/elasticsearch/6.x.nix { };
   elasticsearch = self.elasticsearch_6;
 
