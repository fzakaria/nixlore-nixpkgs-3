From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/39] neutronclient: 3.1.0 -> 6.6.0
Date: Tue, 12 Dec 2017 15:18:18 +0000
Message-ID: <32602.patch.d73a9bf26fa4@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/d73a9bf26fa427f378c7f6ba1ac475a673ec0f29
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neutronclient/default.nix  | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 29 +-------
 2 files changed, 70 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/neutronclient/default.nix

diff --git a/pkgs/development/python-modules/neutronclient/default.nix b/pkgs/development/python-modules/neutronclient/default.nix
new file mode 100644
index 000000000000..3c3d3028ccc9
--- /dev/null
+++ b/pkgs/development/python-modules/neutronclient/default.nix
@@ -0,0 +1,69 @@
+{ lib, fetchPypi, buildPythonPackage
+# buildInputs
+, Babel
+, six
+, simplejson
+, requests
+, keystoneclient
+, keystoneauth1
+, os-client-config
+, oslo-utils
+, oslo-serialization
+, oslo-i18n
+, osc-lib
+, netaddr
+, iso8601
+, debtcollector
+, cliff
+, pbr
+# checkInputs
+, tempest-lib
+, mox3
+, oslotest
+, requests-mock
+, osprofiler
+}:
+
+buildPythonPackage rec {
+  pname = "python-neutronclient";
+  version = "6.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "02pnd6k847wfm6y6hx6ync46xx6ay5c55775jrjvnfhkbn8yvkam";
+  };
+
+  propagatedBuildInputs = [
+    Babel
+    six
+    simplejson
+    requests
+    keystoneclient
+    keystoneauth1
+    os-client-config
+    oslo-utils
+    oslo-serialization
+    oslo-i18n
+    osc-lib
+    netaddr
+    iso8601
+    debtcollector
+    cliff
+    pbr
+  ];
+
+  checkInputs = [
+    tempest-lib
+    mox3
+    oslotest
+    requests-mock
+    osprofiler
+  ];
+
+  meta = with lib; {
+    description = "CLI and Client Library for OpenStack Networking";
+    homepage = "https://docs.openstack.org/python-neutronclient/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79aab41e7815..3cb320f6cde6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12835,34 +12835,7 @@ in {
     };
   };
 
-  neutronclient = buildPythonPackage rec {
-    name = "neutronclient-${version}";
-    version = "3.1.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/python-neutronclient/python-neutronclient-${version}.tar.gz";
-      sha256 = "0g96x5b8lz407in70j6v7jbj613y6sd61b21j1y03x06b2rk5i02";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr six simplejson keystoneclient requests oslo-utils oslo-serialization
-      oslo-i18n netaddr iso8601 cliff argparse
-    ];
-    buildInputs = with self; [
-      tempest-lib mox3 oslotest requests-mock
-    ];
-
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-      # test fails on py3k
-      ${if isPy3k then "substituteInPlace neutronclient/tests/unit/test_cli20_port.py --replace 'test_list_ports_with_fixed_ips_in_csv' 'noop'" else ""}
-    '';
-
-    meta = with stdenv.lib; {
-      description = "Python bindings to the Neutron API";
-      homepage = "http://www.openstack.org/";
-    };
-  };
+  neutronclient = callPackage ../development/python-modules/neutronclient {};
 
   cliff = callPackage ../development/python-modules/cliff {};
 
