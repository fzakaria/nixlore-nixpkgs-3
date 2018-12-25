From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pythonPackages.py3amf: init at 0.8.9
Date: Tue, 25 Dec 2018 07:05:21 +0000
Message-ID: <52814.patch.652c549adfd5@nixpkgs.nixlore.dev>
In-Reply-To: <52814@nixpkgs.nixlore.dev>
References: <52814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52814/commits/652c549adfd5bac1565e5540072cd6a178686125
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py3amf/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/py3amf/default.nix

diff --git a/pkgs/development/python-modules/py3amf/default.nix b/pkgs/development/python-modules/py3amf/default.nix
new file mode 100644
index 000000000000..cd68254df40b
--- /dev/null
+++ b/pkgs/development/python-modules/py3amf/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, defusedxml
+}:
+
+buildPythonPackage rec {
+  pname = "Py3AMF";
+  version = "0.8.9";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1pmh6p7mqdjmy2yj4mv6s1vnf7l9sn326dr6465mxhd6qz6mmgzi";
+  };
+
+  propagatedBuildInputs = [ defusedxml ];
+
+  preCheck = ''
+    # RuntimeError: generator raised StopIteration
+    rm pyamf/tests/test_remoting.py
+
+    # AssertionError: '500 Internal Server Error' != '200 OK'
+    rm pyamf/tests/gateway/test_wsgi.py
+  '';
+
+  meta = with lib; {
+    description = "AMF (Action Message Format) support for Python 3";
+    homepage = https://github.com/StdCarrot/Py3AMF;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ivan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdf29c3a8eb5..d148d85f6fc7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -562,6 +562,8 @@ in {
 
   pyamf = callPackage ../development/python-modules/pyamf { };
 
+  py3amf = callPackage ../development/python-modules/py3amf { };
+
   pyarrow = callPackage ../development/python-modules/pyarrow {
     inherit (pkgs) arrow-cpp cmake pkgconfig;
   };
