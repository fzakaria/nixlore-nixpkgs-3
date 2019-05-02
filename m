From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] pythonPackages.scrapy-crawlera: init at 1.5.0
Date: Thu, 02 May 2019 16:23:53 +0000
Message-ID: <60775.patch.de2df9fec9bf@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/de2df9fec9bf5d4d08c93e3fc5b772b0b7697a36
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scrapy-crawlera/default.nix               | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/scrapy-crawlera/default.nix

diff --git a/pkgs/development/python-modules/scrapy-crawlera/default.nix b/pkgs/development/python-modules/scrapy-crawlera/default.nix
new file mode 100644
index 000000000000..a38bb613bb6f
--- /dev/null
+++ b/pkgs/development/python-modules/scrapy-crawlera/default.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage, fetchPypi, lib
+, scrapy, six, w3lib
+}:
+
+buildPythonPackage rec {
+  pname = "scrapy-crawlera";
+  version = "1.5.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ia92rf8wxai7m8qpcsfy360fd76zy1bx6dmnyzdjc0in16n7vww";
+  };
+
+  propagatedBuildInputs = [ scrapy six w3lib ];
+
+  # Tests are network-based
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Provides easy use of Crawlera with Scrapy";
+    license = licenses.bsd3;
+    homepage = https://scrapy-crawlera.readthedocs.io/;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 621aec076f2c..53dbeaf269c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2312,6 +2312,8 @@ in {
 
   simple-websocket-server = callPackage ../development/python-modules/simple-websocket-server {};
 
+  scrapy-crawlera = callPackage ../development/python-modules/scrapy-crawlera { };
+
   stem = callPackage ../development/python-modules/stem { };
 
   svg-path = callPackage ../development/python-modules/svg-path { };
