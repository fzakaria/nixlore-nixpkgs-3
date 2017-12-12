From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/39] oslo-utils: 3.29.0 -> 3.33.0
Date: Tue, 12 Dec 2017 15:17:50 +0000
Message-ID: <32602.patch.6b6d9fa33b72@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/6b6d9fa33b72b09af1ad038d79f1be1ad4920cc0
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-utils/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 17 +-----
 2 files changed, 58 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-utils/default.nix

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
new file mode 100644
index 000000000000..d5da8c3361a5
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -0,0 +1,57 @@
+{ lib, buildPythonPackage, fetchPypi
+, python
+, funcsigs
+, pyparsing
+, debtcollector
+, netifaces
+, netaddr
+, pytz
+, monotonic
+, oslo-i18n
+, iso8601
+, six
+, pbr
+, coverage
+, oslotest
+, oslosphinx
+, mock
+, ddt
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.utils";
+  version = "3.33.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1gkp8lv1sd03q8mxjxcbaqkkv9v2aa7bx8nxic3q19ajd1i0h6rb";
+  };
+
+  propagatedBuildInputs = [
+    funcsigs
+    pyparsing
+    debtcollector
+    netifaces
+    netaddr
+    pytz
+    monotonic
+    oslo-i18n
+    iso8601
+    six
+    pbr
+  ];
+
+  checkInputs = [ coverage oslosphinx oslotest mock ddt ];
+
+  postPatch = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+    '';
+
+  meta = with lib; {
+    description = "helper library that provides various low-level utility modules/code";
+    homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.utils";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bcad46f4cbf7..4749ccabb5d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12861,23 +12861,8 @@ in {
   };
 
 
-  oslo-utils = buildPythonPackage rec {
-    pname = "oslo.utils";
-    version = "3.29.0";
-    name = "${pname}-${version}";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "0l90ijw96czjd6z8bw88983rsnq5753iw86rhk1wi064w4rs19ig";
-    };
+  oslo-utils = callPackage ../development/python-modules/oslo-utils { };
 
-    propagatedBuildInputs = with self; [ pbr Babel six iso8601 pytz netaddr netifaces
-                                         monotonic oslo-i18n wrapt debtcollector ];
-    buildInputs = with self; [ oslotest mock coverage oslosphinx ];
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-  };
 
   oslo-middleware = buildPythonPackage rec {
     name = "oslo.middleware-${version}";
