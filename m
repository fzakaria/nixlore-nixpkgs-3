From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pyamf: init at 0.8.9
Date: Wed, 28 Aug 2019 21:22:41 +0000
Message-ID: <67656.patch.6ba51e03bf1d@nixpkgs.nixlore.dev>
In-Reply-To: <67656@nixpkgs.nixlore.dev>
References: <67656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67656/commits/6ba51e03bf1dca9af5b2aa8f1ad088341c05a34a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyamf/py3amf.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pyamf/py3amf.nix

diff --git a/pkgs/development/python-modules/pyamf/py3amf.nix b/pkgs/development/python-modules/pyamf/py3amf.nix
new file mode 100644
index 000000000000..c626c707b9b8
--- /dev/null
+++ b/pkgs/development/python-modules/pyamf/py3amf.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchPypi, buildPythonPackage, isPy27, defusedxml, pytest }:
+
+buildPythonPackage rec {
+  pname = "Py3AMF";
+  version = "0.8.9";
+
+  # according to setup.py
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1pmh6p7mqdjmy2yj4mv6s1vnf7l9sn326dr6465mxhd6qz6mmgzi";
+  };
+
+  propagatedBuildInputs = [ defusedxml ];
+
+  checkInputs = [ pytest ];
+  # test_wsgi: attempts network access
+  # test_remoting: obsolete usage of assertRaises
+  checkPhase = ''
+    pytest pyamf/tests \
+      --ignore=pyamf/tests/gateway/test_wsgi.py \
+      --ignore=pyamf/tests/test_remoting.py
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Py3AMF is fork of PyAMF to support Python3";
+    homepage = https://github.com/StdCarrot/Py3AMF;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 250f6660de6a..1f9caf2a072a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -849,7 +849,10 @@ in {
 
   pyairvisual = callPackage ../development/python-modules/pyairvisual { };
 
-  pyamf = callPackage ../development/python-modules/pyamf { };
+  pyamf = if isPy27 then
+            callPackage ../development/python-modules/pyamf { }
+          else
+            callPackage ../development/python-modules/pyamf/py3amf.nix { };
 
   pyarrow = callPackage ../development/python-modules/pyarrow {
     inherit (pkgs) arrow-cpp cmake pkgconfig;
