From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/39] oslo-reports: 0.6.0 -> 1.25.0
Date: Tue, 12 Dec 2017 15:17:54 +0000
Message-ID: <32602.patch.e773d7f3f628@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/e773d7f3f6287eca835e6b6c48f58c7383380bcb
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-reports/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 21 +---------
 2 files changed, 43 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-reports/default.nix

diff --git a/pkgs/development/python-modules/oslo-reports/default.nix b/pkgs/development/python-modules/oslo-reports/default.nix
new file mode 100644
index 000000000000..b1e6dec39c0f
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-reports/default.nix
@@ -0,0 +1,42 @@
+{ lib, buildPythonPackage, fetchPypi
+, python
+, pbr, six
+, oslo-i18n
+, oslo-utils
+, oslo-config
+, oslo-context
+, stevedore
+, Babel
+, coverage
+, testtools
+, oslosphinx
+, oslotest
+, oslo-serialization
+, psutil, jinja2
+, greenlet, eventlet
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.reports";
+  version = "1.25.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1q7v9r5yz2lvpp18dv3j629bkv7a8fg17arblap1ny62s548j47b";
+  };
+
+  propagatedBuildInputs = [ oslo-i18n oslo-utils oslo-serialization six psutil Babel jinja2 pbr ];
+  checkInputs = [ coverage greenlet eventlet oslosphinx oslotest oslo-config ];
+
+  postPatch = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+    '';
+
+  meta = with lib; {
+    description = "generate Guru Meditation Reports for debugging the current state of OpenStack processes";
+    homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.reports";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d0dd9d695bd..1749b29cc6be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12951,26 +12951,7 @@ in {
    };
   };
 
-  oslo-reports = buildPythonPackage rec {
-    name = "oslo.reports-${version}";
-    version = "0.6.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/o/oslo.reports/${name}.tar.gz";
-      sha256 = "0j27mbsa5y1fn9lxn98xs7p9vipcig47srm5sgbgma0ilv125b65";
-    };
-
-    propagatedBuildInputs = with self; [
-      oslo-i18n oslo-utils oslo-serialization six psutil_1 Babel jinja2 pbr psutil_1
-    ];
-    buildInputs = with self; [
-      coverage greenlet eventlet oslosphinx oslotest
-    ];
-
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-  };
+  oslo-reports = callPackage ../development/python-modules/oslo-reports { };
 
   cinderclient = buildPythonPackage rec {
     name = "cinderclient-${version}";
