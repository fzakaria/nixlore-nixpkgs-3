From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/39] futurist: 0.7.0 -> 1.5.0
Date: Tue, 12 Dec 2017 15:18:13 +0000
Message-ID: <32602.patch.08537ac16cf3@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/08537ac16cf3612bbdca97651facdc41edadac9c
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/futurist/default.nix       | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 24 +------
 2 files changed, 65 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/python-modules/futurist/default.nix

diff --git a/pkgs/development/python-modules/futurist/default.nix b/pkgs/development/python-modules/futurist/default.nix
new file mode 100644
index 000000000000..e9e16f5745c8
--- /dev/null
+++ b/pkgs/development/python-modules/futurist/default.nix
@@ -0,0 +1,64 @@
+{ lib, fetchPypi, buildPythonPackage
+# buildInputs
+, futures
+, prettytable
+, contextlib2
+, monotonic
+, six
+, pbr
+# checkInputs
+, eventlet
+, doc8
+, coverage
+, subunit
+, sphinx
+, openstackdocstheme
+, oslotest
+, testrepository
+, testscenarios
+, testtools
+, reno
+}:
+
+buildPythonPackage rec {
+  pname = "futurist";
+  version = "1.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0i2y1acvh2hvwkkqqh9kwhh2z3c2sgxi839jx31y9ipmccm5f0zq";
+  };
+
+  propagatedBuildInputs = [
+    futures
+    prettytable
+    contextlib2
+    monotonic
+    six
+    pbr
+  ];
+
+  # eventlet: socket.getprotobyname('tcp')
+  doCheck = false;
+
+  checkInputs = [
+    eventlet
+    doc8
+    coverage
+    subunit
+    sphinx
+    openstackdocstheme
+    oslotest
+    testrepository
+    testscenarios
+    testtools
+    reno
+  ];
+
+  meta = with lib; {
+    description = "Useful additions to futures, from the future";
+    homepage = "https://docs.openstack.org/futurist/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81e7801712e9..4cd446cddc59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12840,29 +12840,7 @@ in {
    cachetools_1 = callPackage ../development/python-modules/cachetools/1.nix {};
    cachetools = callPackage ../development/python-modules/cachetools {};
 
-   futurist = buildPythonPackage rec {
-     name = "futurist-${version}";
-     version = "0.7.0";
-
-     src = pkgs.fetchurl {
-       url = "mirror://pypi/f/futurist/${name}.tar.gz";
-       sha256 = "0wf0k9xf5xzmi79418xq8zxwr7w7a4g4alv3dds9afb2l8bh9crg";
-     };
-
-     patchPhase = ''
-       sed -i "s/test_gather_stats/noop/" futurist/tests/test_executors.py
-     '';
-
-     propagatedBuildInputs = with self; [
-       contextlib2 pbr six monotonic futures eventlet
-     ];
-     buildInputs = with self; [
-       testtools testscenarios testrepository oslotest subunit
-     ];
-
-     # breaks in sandboxing
-     doCheck = false;
-   };
+  futurist = callPackage ../development/python-modules/futurist {};
 
   oslo-messaging = callPackage ../development/python-modules/oslo-messaging {};
 
