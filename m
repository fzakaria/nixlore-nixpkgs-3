From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/39] networking-hyperv: 2015.1.0 -> 5.0.0
Date: Tue, 12 Dec 2017 15:18:08 +0000
Message-ID: <32602.patch.acea5e0124a8@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/acea5e0124a82d02c3ef7d97429c8e5364696cb9
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking-hyperv/default.nix             | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 27 +------
 2 files changed, 71 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/networking-hyperv/default.nix

diff --git a/pkgs/development/python-modules/networking-hyperv/default.nix b/pkgs/development/python-modules/networking-hyperv/default.nix
new file mode 100644
index 000000000000..3f1a5c07025e
--- /dev/null
+++ b/pkgs/development/python-modules/networking-hyperv/default.nix
@@ -0,0 +1,70 @@
+{ lib, fetchPypi, buildPythonPackage
+, neutronclient
+, pbr
+, oslo-utils
+, oslo-serialization
+, oslo-log
+, oslo-i18n
+, neutron-lib
+, eventlet
+, Babel
+, coverage
+, ddt
+, fixtures
+, mock
+, docutils
+, sphinx
+, oslo-config
+, oslotest
+, testrepository
+, testscenarios
+, testtools
+, openstackdocstheme
+, reno
+}:
+
+buildPythonPackage rec {
+  pname = "networking-hyperv";
+  version = "5.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0y308hvyrdf3hdixrz94j3hns02ism4l3mjikyx78035i2xa4swn";
+  };
+
+  propagatedBuildInputs = [
+    neutronclient
+    pbr
+    oslo-utils
+    oslo-serialization
+    oslo-log
+    oslo-i18n
+    oslo-config
+    neutron-lib
+    eventlet
+    Babel
+  ];
+
+  checkInputs = [
+    coverage
+    ddt
+    fixtures
+    mock
+    docutils
+    sphinx
+    oslo-config
+    oslotest
+    testrepository
+    testscenarios
+    testtools
+    openstackdocstheme
+    reno
+  ];
+
+  meta = with lib; {
+    description = "This project tracks the work to integrate the Hyper-V networking with Neutron";
+    homepage = "https://github.com/openstack/networking-hyperv";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba65de784539..5b5f4854e350 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13325,32 +13325,7 @@ in {
     '';
   };
 
-  networking-hyperv = buildPythonPackage rec {
-    name = "networking-hyperv-${version}";
-    version = "2015.1.0";
-    disabled = isPy3k;  # failing tests
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/n/networking-hyperv/${name}.tar.gz";
-      sha256 = "04wfkl8rffxp6gp7qvhhc8y80cy0akmh3z7k7y2sj6savg9q7jdj";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr Babel oslo-config oslo-i18n oslo-serialization oslo-utils oslo-log
-    ];
-    buildInputs = with self; [
-      testtools testscenarios testrepository oslotest oslosphinx subunit eventlet
-      fixtures mock
-    ];
-
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-      # it has pinned pbr<1.0
-      sed -i '/pbr/d' requirements.txt
-      # https://github.com/openstack/networking-hyperv/commit/56d66fc012846620a60cb8f18df5a1c889fe0e26
-      sed -i 's/from oslo import i18n/import oslo_i18n as i18n/' hyperv/common/i18n.py
-    '';
-  };
+  networking-hyperv =  callPackage ../development/python-modules/networking-hyperv { };
 
   kazoo = buildPythonPackage rec {
     name = "kazoo-${version}";
