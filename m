From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-highcharts: init at 0.4.2
Date: Tue, 28 Jan 2020 09:47:51 +0000
Message-ID: <78684.patch.eb104961805c@nixpkgs.nixlore.dev>
In-Reply-To: <78684@nixpkgs.nixlore.dev>
References: <78684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78684/commits/eb104961805cd0d05068aa5cf49749beeefe2b24
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-highcharts/default.nix             | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-highcharts/default.nix

diff --git a/pkgs/development/python-modules/python-highcharts/default.nix b/pkgs/development/python-modules/python-highcharts/default.nix
new file mode 100644
index 000000000000..5b0a70e16415
--- /dev/null
+++ b/pkgs/development/python-modules/python-highcharts/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, future, jinja2, setuptools }:
+
+buildPythonPackage rec {
+  pname = "python-highcharts";
+  version = "0.4.2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c0f865f982da4c1d276f665f6633b30053b5bc4e8943d67b988379c3411d9d6b";
+  };
+  
+  propagatedBuildInputs = [ future jinja2 setuptools ];
+  
+  meta = with lib; {
+    description = "Python Highcharts wrapper";
+    homepage = "https://github.com/kyper-data/python-highcharts";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..dff585b21e4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1248,6 +1248,8 @@ in {
 
   python-engineio = callPackage ../development/python-modules/python-engineio { };
 
+  python-highcharts = callPackage ../development/python-modules/python-highcharts { };
+
   python-hosts = callPackage ../development/python-modules/python-hosts { };
 
   python-lz4 = callPackage ../development/python-modules/python-lz4 { };
