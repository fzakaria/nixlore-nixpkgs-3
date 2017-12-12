From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/39] glance_store: move to development/python-packages
Date: Tue, 12 Dec 2017 15:17:56 +0000
Message-ID: <32602.patch.1d27b3fe243f@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/1d27b3fe243f431233121a29e6524bfb8cf5a9b4
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix_swiftclient_mocking.patch             | 26 -------
 .../python-modules/glance_store/default.nix   | 70 +++++++++++++++++++
 .../fix_swiftclient_mocking.patch             | 26 +++++++
 pkgs/top-level/python-packages.nix            | 29 +-------
 4 files changed, 97 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fix_swiftclient_mocking.patch
 create mode 100644 pkgs/development/python-modules/glance_store/default.nix
 create mode 100644 pkgs/development/python-modules/glance_store/fix_swiftclient_mocking.patch

diff --git a/pkgs/development/python-modules/fix_swiftclient_mocking.patch b/pkgs/development/python-modules/fix_swiftclient_mocking.patch
deleted file mode 100644
index 027ef56b317c..000000000000
--- a/pkgs/development/python-modules/fix_swiftclient_mocking.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From f37947a7e083532676a9f2ed079dff6bdc19a8e9 Mon Sep 17 00:00:00 2001
-From: Sabari Kumar Murugesan <smurugesan@vmware.com>
-Date: Tue, 15 Sep 2015 14:22:11 -0700
-Subject: [PATCH] Fix swift store tests for latest swiftclient
-
-The latest swiftclient (2.6.0) breaks some of the swift store
-tests as a mock function's parameters got changed.
-
-Change-Id: I36512fbe642f4f12cf1382fdf0e37eccbf1acba4
----
- glance_store/tests/unit/test_swift_store.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/glance_store/tests/unit/test_swift_store.py b/glance_store/tests/unit/test_swift_store.py
-index f738cf9..3fe4699 100644
---- a/glance_store/tests/unit/test_swift_store.py
-+++ b/glance_store/tests/unit/test_swift_store.py
-@@ -92,7 +92,7 @@ def fake_head_container(url, token, container, **kwargs):
-     def fake_put_container(url, token, container, **kwargs):
-         fixture_containers.append(container)
- 
--    def fake_post_container(url, token, container, headers, http_conn=None):
-+    def fake_post_container(url, token, container, headers, **kwargs):
-         for key, value in six.iteritems(headers):
-             fixture_container_headers[key] = value
- 
diff --git a/pkgs/development/python-modules/glance_store/default.nix b/pkgs/development/python-modules/glance_store/default.nix
new file mode 100644
index 000000000000..091a404b4010
--- /dev/null
+++ b/pkgs/development/python-modules/glance_store/default.nix
@@ -0,0 +1,70 @@
+{ lib, buildPythonPackage, fetchPypi
+, jsonschema
+, oslo-config
+, oslo-i18n
+, oslo-serialization
+, oslo-utils
+, oslo-concurrency
+, stevedore
+, mock
+, fixtures
+, subunit
+, requests-mock
+, testrepository
+, testscenarios
+, testtools
+, oslotest
+, oslosphinx
+, boto
+, oslo-vmware
+}:
+
+buildPythonPackage rec {
+  pname = "glance_store";
+  version = "0.9.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16az3lq9szl0ixna9rd82dmn4sfxqyivhn4z3z79vk8qdfip1sr9";
+  };
+
+  patches = [
+      ./fix_swiftclient_mocking.patch
+  ];
+
+  propagatedBuildInputs = [
+    jsonschema
+    oslo-config
+    oslo-i18n
+    oslo-serialization
+    oslo-utils
+    oslo-concurrency
+    stevedore
+  ];
+
+
+  checkInputs = [
+    mock
+    fixtures
+    subunit
+    requests-mock
+    testrepository
+    testscenarios
+    testtools
+    oslotest
+    oslosphinx
+    boto
+    oslo-vmware
+  ];
+
+  # greenlet socket.getprotobyname error
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Glance Store Library";
+    homepage = "http://www.openstack.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ makefu ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/glance_store/fix_swiftclient_mocking.patch b/pkgs/development/python-modules/glance_store/fix_swiftclient_mocking.patch
new file mode 100644
index 000000000000..027ef56b317c
--- /dev/null
+++ b/pkgs/development/python-modules/glance_store/fix_swiftclient_mocking.patch
@@ -0,0 +1,26 @@
+From f37947a7e083532676a9f2ed079dff6bdc19a8e9 Mon Sep 17 00:00:00 2001
+From: Sabari Kumar Murugesan <smurugesan@vmware.com>
+Date: Tue, 15 Sep 2015 14:22:11 -0700
+Subject: [PATCH] Fix swift store tests for latest swiftclient
+
+The latest swiftclient (2.6.0) breaks some of the swift store
+tests as a mock function's parameters got changed.
+
+Change-Id: I36512fbe642f4f12cf1382fdf0e37eccbf1acba4
+---
+ glance_store/tests/unit/test_swift_store.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/glance_store/tests/unit/test_swift_store.py b/glance_store/tests/unit/test_swift_store.py
+index f738cf9..3fe4699 100644
+--- a/glance_store/tests/unit/test_swift_store.py
++++ b/glance_store/tests/unit/test_swift_store.py
+@@ -92,7 +92,7 @@ def fake_head_container(url, token, container, **kwargs):
+     def fake_put_container(url, token, container, **kwargs):
+         fixture_containers.append(container)
+ 
+-    def fake_post_container(url, token, container, headers, http_conn=None):
++    def fake_post_container(url, token, container, headers, **kwargs):
+         for key, value in six.iteritems(headers):
+             fixture_container_headers[key] = value
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec895fd538c5..5f485854f484 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13285,34 +13285,7 @@ in {
     '';
   };
 
-  glance_store = buildPythonPackage rec {
-    name = "glance_store-${version}";
-    version = "0.9.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/g/glance_store/${name}.tar.gz";
-      sha256 = "16az3lq9szl0ixna9rd82dmn4sfxqyivhn4z3z79vk8qdfip1sr9";
-    };
-
-    # remove on next version bump
-    patches = [
-       ../development/python-modules/fix_swiftclient_mocking.patch
-    ];
-
-    propagatedBuildInputs = with self; [
-      oslo-config oslo-i18n oslo-serialization oslo-utils oslo-concurrency stevedore
-      enum34 eventlet six jsonschema swiftclient httplib2 pymongo
-    ];
-    buildInputs = with self; [
-      mock fixtures subunit requests-mock testrepository testscenarios testtools
-      oslotest oslosphinx boto oslo-vmware
-    ];
-
-    meta = with stdenv.lib; {
-      description = "Glance Store Library";
-      homepage = "http://www.openstack.org/";
-    };
-  };
+  glance_store = callPackage ../development/python-modules/glance_store { };
 
   swiftclient = buildPythonPackage rec {
     name = "swiftclient-${version}";
