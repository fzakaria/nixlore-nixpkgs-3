From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/39] python-swiftclient: 2.6.0 -> 3.4.0
Date: Tue, 12 Dec 2017 15:17:57 +0000
Message-ID: <32602.patch.e73f3447d669@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/e73f3447d6698dbedd6e974623a94b6820217744
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename from swiftclient to python-swiftclient
---
 .../python-swiftclient/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 26 +--------------
 2 files changed, 33 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-swiftclient/default.nix

diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
new file mode 100644
index 000000000000..5a7091e6a68f
--- /dev/null
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonPackage, fetchPypi
+, isPy3k, python
+, pbr, requests, six, futures
+, testtools, testrepository, mock
+, keystoneauth1
+}:
+buildPythonPackage rec {
+  pname = "python-swiftclient";
+  version = "3.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0z86a69hrj4fgjr68ag6wxg20wdsan7cjvjpvnay4xnhkcrsxxsl";
+  };
+
+  propagatedBuildInputs = [
+    pbr requests six
+  ] ++ lib.optional (!isPy3k) futures ;
+  buildInputs = [
+    testtools testrepository mock keystoneauth1
+  ];
+
+  patchPhase = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+  '';
+
+  meta = with lib; {
+    description = "Python bindings to the OpenStack Object Storage API";
+    homepage = "http://www.openstack.org/";
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f485854f484..9c6d472411f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13287,31 +13287,7 @@ in {
 
   glance_store = callPackage ../development/python-modules/glance_store { };
 
-  swiftclient = buildPythonPackage rec {
-    name = "swiftclient-${version}";
-    version = "2.6.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/python-swiftclient/python-swiftclient-${version}.tar.gz";
-      sha256 = "1j33l4z9vqh0scfncl4fxg01zr1hgqxhhai6gvcih1gccqm4nd7p";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr requests futures six
-    ];
-    buildInputs = with self; [
-      testtools testrepository mock
-    ];
-
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-
-    meta = with stdenv.lib; {
-      description = "Python bindings to the OpenStack Object Storage API";
-      homepage = "http://www.openstack.org/";
-    };
-  };
+  python-swiftclient = callPackage ../development/python-modules/python-swiftclient { };
 
 
   castellan = buildPythonPackage rec {
