From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/39] barbicanclient: 3.3.0 -> 4.5.2
Date: Tue, 12 Dec 2017 15:18:16 +0000
Message-ID: <32602.patch.ab68fa38fde9@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/ab68fa38fde9ce386835f66c1a6da195427d43ff
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/barbicanclient/default.nix | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 23 +-----
 2 files changed, 72 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/barbicanclient/default.nix

diff --git a/pkgs/development/python-modules/barbicanclient/default.nix b/pkgs/development/python-modules/barbicanclient/default.nix
new file mode 100644
index 000000000000..ef5329e8be68
--- /dev/null
+++ b/pkgs/development/python-modules/barbicanclient/default.nix
@@ -0,0 +1,71 @@
+{ lib, fetchPypi, buildPythonPackage
+# buildInputs
+, six
+, requests
+, pbr
+, oslo-utils
+, oslo-serialization
+, oslo-i18n
+, keystoneauth1
+, cliff
+# checkInputs
+, fixtures
+, requests-mock
+, mock
+, testrepository
+, testtools
+, oslotest
+, nose
+, oslo-config
+, openstackclient
+, sphinx
+, openstackdocstheme
+}:
+
+buildPythonPackage rec {
+  pname = "python-barbicanclient";
+  version = "4.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1xpnrlnvgq1b9pvsp7wnyqcs29yw9rb34i42fnaqlrxdh547w05k";
+  };
+
+  propagatedBuildInputs = [
+    six
+    requests
+    pbr
+    oslo-utils
+    oslo-serialization
+    oslo-i18n
+    keystoneauth1
+    cliff
+  ];
+
+  # openstackclient has broken dependencies
+  doCheck = false;
+  checkInputs = [
+    fixtures
+    requests-mock
+    mock
+    testrepository
+    testtools
+    oslotest
+    nose
+    oslo-config
+    openstackclient
+    sphinx
+    openstackdocstheme
+  ];
+
+  postPatch = ''
+    sed -i /hacking/d test-requirements.txt
+  '';
+
+  meta = with lib; {
+    description = "Client Library for OpenStack Barbican Key Management API";
+    homepage = "https://docs.openstack.org/python-barbicanclient/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60705b2997a5..7155e48dbf18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3029,28 +3029,7 @@ in {
 
   oslo-vmware = callPackage ../development/python-modules/oslo-vmware { };
 
-  barbicanclient = buildPythonPackage rec {
-    name = "barbicanclient-${version}";
-    version = "3.3.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/python-barbicanclient/python-barbicanclient-${version}.tar.gz";
-      sha256 = "1kxnxiijvkkc8ahlfbkslpzxcbah7y5pi86hvkyac62xzda87inm";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr argparse requests six keystoneclient cliff oslo-i18n oslo-serialization
-      oslo-utils
-    ];
-    buildInputs = with self; [
-      oslosphinx oslotest requests-mock
-    ];
-
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-  };
-
+  barbicanclient = callPackage ../development/python-modules/barbicanclient {};
 
   ironicclient = buildPythonPackage rec {
     name = "ironicclient-${version}";
