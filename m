From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] locustio: 0.7.2 -> 0.7.5
Date: Thu, 14 Sep 2017 03:16:12 +0000
Message-ID: <29345.patch.cb9ce4039755@nixpkgs.nixlore.dev>
In-Reply-To: <29345@nixpkgs.nixlore.dev>
References: <29345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29345/commits/cb9ce4039755c88905394a8d335c96efb52810d3
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/locustio/default.nix       | 27 +++++++++++++++++++
 .../python-modules/locustio/gevent.patch      | 13 +++++++++
 pkgs/top-level/python-packages.nix            | 17 +-----------
 3 files changed, 41 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/locustio/default.nix
 create mode 100644 pkgs/development/python-modules/locustio/gevent.patch

diff --git a/pkgs/development/python-modules/locustio/default.nix b/pkgs/development/python-modules/locustio/default.nix
new file mode 100644
index 000000000000..066f33b72f89
--- /dev/null
+++ b/pkgs/development/python-modules/locustio/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonPackage, fetchPypi, msgpack, requests, flask, gevent
+, pyzmq, mock, unittest2 }:
+
+buildPythonPackage rec {
+  pname = "locustio";
+  version = "0.7.5";
+  name  = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ln7n3mx38syh6302nkg1klncyjh68xndjrfdalnkvqvflidmpg6";
+  };
+  patches = [
+    ./gevent.patch
+  ];
+
+  propagatedBuildInputs = [ msgpack requests flask gevent pyzmq ];
+  buildInputs = [ mock unittest2 ];
+  # Build test fails due to newer flask version than test suite allows.
+  # See: https://github.com/locustio/locust/issues/637
+  doCheck = false;
+
+  meta = {
+    homepage = http://locust.io/;
+    description = "A load testing tool";
+  };
+}
diff --git a/pkgs/development/python-modules/locustio/gevent.patch b/pkgs/development/python-modules/locustio/gevent.patch
new file mode 100644
index 000000000000..ece11b893233
--- /dev/null
+++ b/pkgs/development/python-modules/locustio/gevent.patch
@@ -0,0 +1,13 @@
+diff --git i/setup.py w/setup.py
+index 6ff3608..01fb13c 100644
+--- i/setup.py
++++ w/setup.py
+@@ -53,7 +53,7 @@ setup(
+     packages=find_packages(exclude=['ez_setup', 'examples', 'tests']),
+     include_package_data=True,
+     zip_safe=False,
+-    install_requires=["gevent==1.1.1", "flask>=0.10.1", "requests>=2.9.1", "msgpack-python>=0.4.2"],
++    install_requires=["gevent==1.2.2", "flask>=0.10.1", "requests>=2.9.1", "msgpack-python>=0.4.2"],
+     tests_require=['unittest2', 'mock', 'pyzmq'],
+     entry_points={
+         'console_scripts': [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8e20043b784..5e19813fc2ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11482,22 +11482,7 @@ in {
     };
   };
 
-  locustio = buildPythonPackage rec {
-    name = "locustio-0.7.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/l/locustio/${name}.tar.gz";
-      sha256 = "c9ca6fdfe6a6fb187a3d54ddf9b1518196348e8f20537f0a14ca81a264ffafa2";
-    };
-
-    propagatedBuildInputs = [ self.msgpack self.requests self.flask self.gevent_1_2_2 self.pyzmq ];
-    buildInputs = [ self.mock self.unittest2 ];
-
-    meta = {
-      homepage = http://locust.io/;
-      description = "A load testing tool";
-    };
-  };
+  locustio = callPackage ../development/python-modules/locustio {};
 
   llvmlite = callPackage ../development/python-modules/llvmlite {llvm=pkgs.llvm_4;};
 
