From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/39] oslo-cache: 0.9.0 -> 1.27.0
Date: Tue, 12 Dec 2017 15:18:07 +0000
Message-ID: <32602.patch.32e01291fcd4@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/32e01291fcd4397b4a1c6bdbd2687d2324aeca3f
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-cache/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 20 +--------
 2 files changed, 44 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-cache/default.nix

diff --git a/pkgs/development/python-modules/oslo-cache/default.nix b/pkgs/development/python-modules/oslo-cache/default.nix
new file mode 100644
index 000000000000..6120d63a1a70
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-cache/default.nix
@@ -0,0 +1,43 @@
+{ lib, buildPythonPackage, fetchPypi
+, python
+, pbr, six
+, oslo-i18n
+, oslo-config
+, oslo-utils
+, oslo-log
+, Babel
+, dogpile_cache
+, oslosphinx
+, oslotest
+, pymongo, memcached
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.cache";
+  version = "1.27.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1vmln4cr90fdcblnyrkwqgwbb4bjkc9w887r7parpg6ap892d035";
+  };
+
+  buildInputs = [ pbr ];
+  propagatedBuildInputs = [
+      Babel dogpile_cache six oslo-config oslo-i18n oslo-log oslo-utils
+  ];
+  checkInputs = [
+      oslosphinx oslotest memcached pymongo
+  ];
+
+  postPatch = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+  '';
+
+  meta = with lib; {
+    description = "a library for caching based on dogpile";
+    homepage = "http://wiki.openstack.org/wiki/Oslo#oslo.cache";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d02ff453018..ba65de784539 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13146,25 +13146,7 @@ in {
     };
   };
 
-  oslo-cache = buildPythonPackage rec {
-    name = "oslo.cache-${version}";
-    version = "0.9.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/o/oslo.cache/${name}.tar.gz";
-      sha256 = "0dzvm5xkfj1alf469d7v3syig9f91kjh4p55k57ykgaww3y4cdjp";
-    };
-
-    propagatedBuildInputs = with self; [
-      Babel dogpile_cache six oslo-config oslo-i18n oslo-log oslo-utils
-    ];
-    buildInputs = with self; [
-      oslosphinx oslotest memcached pymongo
-    ];
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-  };
+  oslo-cache = callPackage ../development/python-modules/oslo-cache { };
 
   pecan = callPackage ../development/python-modules/pecan { };
 
