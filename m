From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/39] oslo-context: 2.18.1 -> 2.18.3
Date: Tue, 12 Dec 2017 15:17:49 +0000
Message-ID: <32602.patch.57141ac11aab@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/57141ac11aab2e2913d9381f3037628a2b327409
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-context/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 17 +-------
 2 files changed, 40 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-context/default.nix

diff --git a/pkgs/development/python-modules/oslo-context/default.nix b/pkgs/development/python-modules/oslo-context/default.nix
new file mode 100644
index 000000000000..1b586d1d4c32
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-context/default.nix
@@ -0,0 +1,39 @@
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
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.context";
+  version = "2.19.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0bdns9pljqlwh8xvpkw3bdq8zdi2hg86wxfgpddrbrlifnbnap14";
+  };
+
+  propagatedBuildInputs = [ pbr Babel ];
+  checkInputs = [ coverage oslosphinx oslotest ];
+
+  postPatch = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+    '';
+
+  meta = with lib; {
+    description = "maintain useful information about a request context";
+    homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.context";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3adf3b7d9063..bcad46f4cbf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13781,22 +13781,7 @@ in {
     '';
   };
 
-  oslo-context = buildPythonPackage rec {
-    name = "${pname}-${version}";
-    pname = "oslo.context";
-    version = "2.18.1";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "1sc7qrwffsm15m91c17k0xiglv6bxh9sbksvxvrrgja82m57mgh6";
-    };
-
-    propagatedBuildInputs = with self; [ pbr Babel ];
-    buildInputs = with self; [ oslotest coverage oslosphinx ];
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-  };
+  oslo-context = callPackage ../development/python-modules/oslo-context { };
 
   oslo-i18n = buildPythonPackage rec {
     name = "oslo.i18n-${version}";
