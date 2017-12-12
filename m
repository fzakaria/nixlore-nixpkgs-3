From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/39] oslo-middleware: 2.9.0 -> 3.33.0
Date: Tue, 12 Dec 2017 15:17:51 +0000
Message-ID: <32602.patch.e468f8407b7d@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/e468f8407b7dfa9119d510cb6c58deaf22641fa9
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oslo-middleware/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 27 +-----------
 2 files changed, 44 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-middleware/default.nix

diff --git a/pkgs/development/python-modules/oslo-middleware/default.nix b/pkgs/development/python-modules/oslo-middleware/default.nix
new file mode 100644
index 000000000000..1cd39cad319a
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-middleware/default.nix
@@ -0,0 +1,43 @@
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
+, statsd
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.middleware";
+  version = "3.33.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06313mxzr5r1zn0l408jwgsbvxlhq14xxqrbdxnmbgj5am3ig8qb";
+  };
+
+  propagatedBuildInputs = [
+    oslo-i18n six oslo-utils pbr oslo-config Babel oslo-context stevedore statsd
+  ];
+  checkInputs = [ coverage testtools oslosphinx oslotest oslo-serialization ];
+
+  postPatch = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+    '';
+
+  meta = with lib; {
+    description = "Oslo Middleware";
+    homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.middleware";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4749ccabb5d7..a3a46b24ff1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12863,32 +12863,7 @@ in {
 
   oslo-utils = callPackage ../development/python-modules/oslo-utils { };
 
-
-  oslo-middleware = buildPythonPackage rec {
-    name = "oslo.middleware-${version}";
-    version = "2.9.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/o/oslo.middleware/${name}.tar.gz";
-      sha256 = "14acinchdpmc1in39mz9kh1h2rd1ygwg3zdhbwzrlhy8wbzzi4w9";
-    };
-
-    propagatedBuildInputs = with self; [
-      oslo-i18n six oslo-utils pbr oslo-config Babel oslo-context stevedore
-      jinja2 webob debtcollector
-    ];
-    buildInputs = with self; [
-      coverage testtools oslosphinx oslotest
-    ];
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-      sed -i '/ordereddict/d' requirements.txt
-    '';
-
-    meta = with stdenv.lib; {
-      homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.middleware";
-    };
-  };
+  oslo-middleware = callPackage ../development/python-modules/oslo-middleware { };
 
   oslo-versionedobjects = buildPythonPackage rec {
      name = "oslo.versionedobjects-${version}";
