From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] oslo.vmware: 1.22.0 -> 2.25.0
Date: Tue, 12 Dec 2017 15:17:52 +0000
Message-ID: <32602.patch.1ee3c3c182bd@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/1ee3c3c182bd77ebe8d6c3612514440f97cd1a73
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-vmware/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 19 +------
 2 files changed, 53 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-vmware/default.nix

diff --git a/pkgs/development/python-modules/oslo-vmware/default.nix b/pkgs/development/python-modules/oslo-vmware/default.nix
new file mode 100644
index 000000000000..fce6252f6efb
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-vmware/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, python, pkgs
+, pbr, six
+, iso8601, netaddr
+, oslo-i18n, oslo-utils
+, stevedore
+, Babel
+, coverage
+, testtools
+, oslosphinx
+, mock
+, iana-etc, libredirect
+, pyyaml, eventlet, requests, urllib3,oslo-concurrency, suds-jurko
+, bandit, testscenarios, testrepository, ddt
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.vmware";
+  version = "2.25.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "01i3nsr722r9yczjjsa2xqqzx42jlpldznk111dkc0lihz269x14";
+  };
+
+  propagatedBuildInputs = [
+    pbr stevedore netaddr iso8601 six oslo-i18n oslo-utils Babel pyyaml eventlet
+    requests urllib3 oslo-concurrency suds-jurko
+  ];
+
+  checkInputs = [ bandit oslosphinx coverage testtools testscenarios testrepository mock ddt ];
+
+  # 1. ImportError: cannot import name greenthread
+  # 2. socket.getprotobyname('tcp')
+  preCheck = ''
+    rm oslo_vmware/tests/test_image_transfer.py \
+       oslo_vmware/tests/test_api.py
+  '';
+
+  postPatch = ''
+
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+    '';
+
+  meta = with stdenv.lib; {
+    description = "provides for a shared location for code common to the VMware drivers in several projects";
+    homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.vwmare";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3a46b24ff1d..554bf7ed3f01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3045,24 +3045,7 @@ in {
 
   curtsies = callPackage ../development/python-modules/curtsies { };
 
-  oslo-vmware = buildPythonPackage rec {
-    name = "oslo.vmware-${version}";
-    version = "1.22.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/o/oslo.vmware/${name}.tar.gz";
-      sha256 = "1119q3x2y3hjz3p784byr13aqay75pbj4cb8v43gjq5piqlpp16x";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr stevedore netaddr iso8601 six oslo-i18n oslo-utils Babel pyyaml eventlet
-      requests urllib3 oslo-concurrency suds-jurko
-    ];
-    buildInputs = with self; [
-      bandit oslosphinx coverage testtools testscenarios testrepository mock
-
-    ];
-  };
+  oslo-vmware = callPackage ../development/python-modules/oslo-vmware { };
 
   barbicanclient = buildPythonPackage rec {
     name = "barbicanclient-${version}";
