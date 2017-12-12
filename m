From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] novaclient: 2.31.0 -> 9.1.1
Date: Tue, 12 Dec 2017 15:18:20 +0000
Message-ID: <32602.patch.5579cc57e88c@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/5579cc57e88cbe737d08448d84fd798ecb84835c
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-novaclient/default.nix             | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 34 +-------
 2 files changed, 87 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-novaclient/default.nix

diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
new file mode 100644
index 000000000000..07b565d51fb4
--- /dev/null
+++ b/pkgs/development/python-modules/python-novaclient/default.nix
@@ -0,0 +1,86 @@
+{ lib, fetchPypi, buildPythonPackage
+# buildInputs
+, Babel
+, six
+, simplejson
+, prettytable
+, oslo-utils
+, oslo-serialization
+, oslo-i18n
+, iso8601
+, keystoneauth1
+, pbr
+# checkInputs
+, bandit
+, coverage
+, fixtures
+, keyring
+, mock
+, keystoneclient
+, cinderclient
+, glanceclient
+, neutronclient
+, requests-mock
+, sphinx
+, os-client-config
+, openstackdocstheme
+, osprofiler
+, testrepository
+, testscenarios
+, testtools
+, tempest-lib
+, reno
+}:
+
+buildPythonPackage rec {
+  pname = "python-novaclient";
+  version = "9.1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0a74k6vxylhnxpyvh5akak22618n54klg8d82r26bcpl56sc0rgf";
+  };
+
+  propagatedBuildInputs = [
+    Babel
+    six
+    simplejson
+    prettytable
+    oslo-utils
+    oslo-serialization
+    oslo-i18n
+    iso8601
+    keystoneauth1
+    pbr
+  ];
+
+  checkInputs = [
+    bandit
+    coverage
+    fixtures
+    keyring
+    mock
+    keystoneclient
+    cinderclient
+    glanceclient
+    neutronclient
+    requests-mock
+    sphinx
+    os-client-config
+    openstackdocstheme
+    osprofiler
+    testrepository
+    testscenarios
+    testtools
+    tempest-lib
+    reno
+  ];
+
+  meta = with lib; {
+    description = "Client library for OpenStack Compute API";
+    homepage = "http://docs.openstack.org/developer/python-novaclient";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a0438416d6d8..9a2793fc19db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3054,39 +3054,7 @@ in {
     };
   };
 
-  novaclient = buildPythonPackage rec {
-    name = "novaclient-${version}";
-    version = "2.31.0";
-
-    src = pkgs.fetchurl {
-      url = "https://github.com/openstack/python-novaclient/archive/${version}.tar.gz";
-      sha256 = "0cd49yz9qhpv1srg6wwjnivyb3i8zjxda0h439158qv9w6bfqhdf";
-    };
-
-    PBR_VERSION = "${version}";
-
-    buildInputs = with self; [
-      pbr testtools testscenarios testrepository requests-mock fixtures ];
-    propagatedBuildInputs = with self; [
-      Babel argparse prettytable requests simplejson six iso8601
-      keystoneclient tempest-lib ];
-
-    # TODO: check if removing this test is really harmless
-    preCheck = ''
-      substituteInPlace novaclient/tests/unit/v2/test_servers.py --replace "test_get_password" "noop"
-    '';
-
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-
-    meta = {
-      homepage = https://github.com/openstack/python-novaclient/;
-      description = "Client library and command line tool for the OpenStack Nova API";
-      license = stdenv.lib.licenses.asl20;
-      platforms = stdenv.lib.platforms.linux;
-    };
-  };
+  novaclient = callPackage ../development/python-modules/python-novaclient {};
 
   tablib = buildPythonPackage rec {
     name = "tablib-${version}";
