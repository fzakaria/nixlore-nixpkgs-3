From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] pythonPackages.shub: init at 2.8.2
Date: Thu, 02 May 2019 16:23:52 +0000
Message-ID: <60775.patch.b2443578f8a0@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/b2443578f8a0104250e4d7de6aebf13dde83ed45
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shub/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/shub/default.nix

diff --git a/pkgs/development/python-modules/shub/default.nix b/pkgs/development/python-modules/shub/default.nix
new file mode 100644
index 000000000000..1154da040911
--- /dev/null
+++ b/pkgs/development/python-modules/shub/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage, fetchPypi, lib
+, click, docker-py, pip, pyyaml, retrying, requests
+, scrapinghub, tqdm, six, tox, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "shub";
+  version = "2.8.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "10v8hh21jjc16hhsjzcxqmjpysz5ans7pm5pcxizj6029mjkm3ix";
+  };
+
+  propagatedBuildInputs = [
+    click
+    docker-py
+    pip
+    pyyaml
+    retrying
+    requests
+    scrapinghub
+    tqdm
+    six
+  ];
+
+  # Tests complain about homeless shelter due to the library looking
+  # for the configuration file .scrapinghub.yml in the home
+  doCheck = false;
+
+  meta = with lib; {
+    description = "The Scrapinghub command line client. It allows you to deploy projects or dependencies, schedule spiders, and retrieve scraped data or logs without leaving the command line";
+    license = licenses.mit;
+    homepage = http://shub.readthedocs.io/;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54437f58a5b0..621aec076f2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -851,6 +851,8 @@ in {
 
   serversyncstorage = callPackage ../development/python-modules/serversyncstorage {};
 
+  shub = callPackage ../development/python-modules/shub {};
+
   shellingham = callPackage ../development/python-modules/shellingham {};
 
   simpleeval = callPackage ../development/python-modules/simpleeval { };
