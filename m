From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] pythonPackages.eventlet: 0.20.0 -> 0.24.1
Date: Tue, 11 Sep 2018 17:07:23 +0000
Message-ID: <46531.patch.e3028cfb44b9@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/e3028cfb44b92473a2cc17a1fcfcd26cecbbaa41
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - changed to fetchPypi
 - moved to python-modules
 - only 23/300 tests fail (so skip check)
---
 .../python-modules/eventlet/default.nix       | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 23 +---------
 2 files changed, 43 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/eventlet/default.nix

diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
new file mode 100644
index 000000000000..c3cd15bd9eae
--- /dev/null
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, dnspython
+, pyopenssl
+, enum34
+, greenlet
+, monotonic
+, six
+, isPyPy
+, pythonOlder
+, pkgs
+, nose
+, httplib2
+, pyzmq
+, psycopg2
+}:
+
+buildPythonPackage rec {
+  pname = "eventlet";
+  version = "0.24.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d9d31a3c8dbcedbcce5859a919956d934685b17323fc80e1077cb344a2ffa68d";
+  };
+
+  # too many transient errors to bother (23 fails  / 300)
+  doCheck = false;
+
+  checkInputs = [ nose ];
+  propagatedBuildInputs = [ dnspython monotonic six ]
+      ++ stdenv.lib.optionals (!isPyPy) [ greenlet ]
+      ++ stdenv.lib.optionals (pythonOlder "3.4") [ enum34 ];
+
+  meta = with stdenv.lib; {
+    homepage = https://pypi.python.org/pypi/eventlet/;
+    license = licenses.mit;
+    description = "A concurrent networking library for Python";
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2608f32c1251..fa78a04cd7dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5067,28 +5067,7 @@ in {
     };
   };
 
-  eventlet = buildPythonPackage rec {
-    pname = "eventlet";
-    version = "0.20.0";
-    name = "${pname}-${version}";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "15bq5ybbigxnp5xwkps53zyhlg15lmcnq3ny2dppj0r0bylcs5rf";
-    };
-
-    buildInputs = with self; [ nose httplib2 pyopenssl  ];
-
-    doCheck = false;  # too much transient errors to bother
-
-    propagatedBuildInputs = optionals (!isPyPy) [ self.greenlet ] ++
-      (with self; [ enum-compat ]) ;
-
-    meta = {
-      homepage = https://pypi.python.org/pypi/eventlet/;
-      description = "A concurrent networking library for Python";
-    };
-  };
+  eventlet = callPackage ../development/python-modules/eventlet { };
 
   exifread = buildPythonPackage rec {
     name = "ExifRead-2.1.2";
