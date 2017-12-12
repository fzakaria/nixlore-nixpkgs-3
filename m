From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/39] oslo-log: 3.35.0 -> 3.31.0
Date: Tue, 12 Dec 2017 15:17:53 +0000
Message-ID: <32602.patch.fc690e115b03@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/fc690e115b0305bb5fe85e5cb3b66720401285e1
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-log/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 20 +--------
 2 files changed, 45 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-log/default.nix

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
new file mode 100644
index 000000000000..13e9af84707b
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, buildPythonPackage, fetchPypi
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
+, oslotest, iso8601, debtcollector, dateutil
+, oslo-serialization, pyinotify
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.log";
+  version = "3.35.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16fs9mxwchd15v7gwgz28jifxdzsga8vllgspcrgdvlhxfwbzlxr";
+  };
+
+  propagatedBuildInputs = [
+    pbr Babel six iso8601 debtcollector dateutil
+    oslo-utils oslo-i18n oslo-config oslo-serialization oslo-context
+  ] ++ stdenv.lib.optional stdenv.isLinux pyinotify;
+
+  checkInputs = [ coverage oslosphinx oslotest ];
+
+  postPatch = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+    '';
+
+  meta = with stdenv.lib; {
+    description = "a logging configuration library";
+    homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.log";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 554bf7ed3f01..7d0dd9d695bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13704,25 +13704,7 @@ in {
 
   olefile = callPackage ../development/python-modules/olefile { };
 
-  oslo-log = buildPythonPackage rec {
-    name = "${pname}-${version}";
-    pname = "oslo.log";
-    version = "3.31.0";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "1w08cl98n8592pvb2gw01mqlwi8nnnpg1zy10mvj6xdpvfk2yqzz";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr Babel six iso8601 debtcollector dateutil
-      oslo-utils oslo-i18n oslo-config oslo-serialization oslo-context
-    ] ++ stdenv.lib.optional stdenv.isLinux pyinotify;
-    buildInputs = with self; [ oslotest oslosphinx ];
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-  };
+  oslo-log = callPackage ../development/python-modules/oslo-log { };
 
   oslo-context = callPackage ../development/python-modules/oslo-context { };
 
