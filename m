From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/39] castellan: 0.2.1 -> 0.16.0
Date: Tue, 12 Dec 2017 15:18:19 +0000
Message-ID: <32602.patch.85e0fadec7ce@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/85e0fadec7ceb3e571f4918179ff243d7dc0c4ba
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/castellan/default.nix      | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 28 +-------
 2 files changed, 72 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/castellan/default.nix

diff --git a/pkgs/development/python-modules/castellan/default.nix b/pkgs/development/python-modules/castellan/default.nix
new file mode 100644
index 000000000000..f4b2d9018506
--- /dev/null
+++ b/pkgs/development/python-modules/castellan/default.nix
@@ -0,0 +1,71 @@
+{ lib, fetchPypi, buildPythonPackage
+# buildInputs
+, keystoneauth1
+, stevedore
+, oslo-utils
+, oslo-log
+, oslo-i18n
+, oslo-context
+, oslo-config
+, barbicanclient
+, cryptography
+, Babel
+, pbr
+# checkInputs
+, coverage
+, subunit
+, sphinx
+, openstackdocstheme
+, oslotest
+, testrepository
+, testscenarios
+, testtools
+, bandit
+, reno
+# , pifpaf
+}:
+
+buildPythonPackage rec {
+  pname = "castellan";
+  version = "0.16.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08xa2k85jv77pnfgr0islhasd4bscivm8bdxi1gr81qxw35qyqmf";
+  };
+
+  propagatedBuildInputs = [
+    keystoneauth1
+    stevedore
+    oslo-utils
+    oslo-log
+    oslo-i18n
+    oslo-context
+    oslo-config
+    barbicanclient
+    cryptography
+    Babel
+    pbr
+  ];
+
+  checkInputs = [
+    coverage
+    subunit
+    sphinx
+    openstackdocstheme
+    oslotest
+    testrepository
+    testscenarios
+    testtools
+    bandit
+    reno
+    # pifpaf
+  ];
+
+  meta = with lib; {
+    description = "Generic Key Manager interface for OpenStack";
+    homepage = "https://docs.openstack.org/castellan/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cb320f6cde6..a0438416d6d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13102,33 +13102,7 @@ in {
   python-swiftclient = callPackage ../development/python-modules/python-swiftclient { };
 
 
-  castellan = buildPythonPackage rec {
-    name = "castellan-${version}";
-    version = "0.2.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/c/castellan/${name}.tar.gz";
-      sha256 = "1im9b4qzq4yhn17jjc8927b3hn06h404vsx8chddw2jfp0v4ryfj";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr Babel cryptography oslo-config oslo-context oslo-log oslo-policy
-      oslo-serialization oslo-utils
-    ];
-    buildInputs = with self; [
-      subunit barbicanclient oslosphinx oslotest testrepository testtools
-      testscenarios
-    ];
-
-    preCheck = ''
-      # uses /etc/castellan/castellan-functional.conf
-      rm castellan/tests/functional/key_manager/test_barbican_key_manager.py
-    '';
-
-    meta = with stdenv.lib; {
-      homepage = "https://github.com/yahoo/Zake";
-    };
-  };
+  castellan = callPackage ../development/python-modules/castellan {};
 
   zake = buildPythonPackage rec {
     name = "zake-${version}";
