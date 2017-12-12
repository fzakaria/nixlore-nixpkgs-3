From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/39] osc-lib: init at 1.7.0
Date: Tue, 12 Dec 2017 15:18:17 +0000
Message-ID: <32602.patch.251dc3cba01d@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/251dc3cba01dd8d50ed44c585a8fd3df3de65770
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osc-lib/default.nix        | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/osc-lib/default.nix

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
new file mode 100644
index 000000000000..6953485c8eba
--- /dev/null
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -0,0 +1,74 @@
+{ lib, fetchPypi, buildPythonPackage
+# buildInputs
+, stevedore
+, six
+, simplejson
+, pbr
+, oslo-utils
+, oslo-i18n
+, os-client-config
+, keystoneauth1
+, cliff
+, Babel
+# checkInputs
+, coverage
+, fixtures
+, mock
+, oslotest
+, requests-mock
+, sphinx
+, os-testr
+, testrepository
+, testtools
+, osprofiler
+, bandit
+, openstackdocstheme
+, reno
+}:
+
+# osc-lib = callPackage ../development/python-modules/osc-lib {};
+buildPythonPackage rec {
+  pname = "osc-lib";
+  version = "1.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0y7c26fh48wyrjxhiz3qwkax97mr36h7y9inv39zhy2l7vqp5vkx";
+  };
+
+  propagatedBuildInputs = [
+    stevedore
+    six
+    simplejson
+    pbr
+    oslo-utils
+    oslo-i18n
+    os-client-config
+    keystoneauth1
+    cliff
+    Babel
+  ];
+
+  checkInputs = [
+    coverage
+    fixtures
+    mock
+    oslotest
+    requests-mock
+    sphinx
+    os-testr
+    testrepository
+    testtools
+    osprofiler
+    bandit
+    openstackdocstheme
+    reno
+  ];
+
+  meta = with lib; {
+    description = "OpenStackClient Library";
+    homepage = "http://docs.openstack.org/developer/osc-lib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7155e48dbf18..79aab41e7815 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12890,6 +12890,7 @@ in {
     };
   };
 
+  osc-lib = callPackage ../development/python-modules/osc-lib {};
 
   oslo-db = buildPythonPackage rec {
     name = "oslo.db-${version}";
