From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/39] amqp: 2.1.4 -> 2.2.2
Date: Tue, 12 Dec 2017 15:18:15 +0000
Message-ID: <32602.patch.de05536fb102@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/de05536fb102def6c1c5a00393dfb2211a3a53be
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amqp/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 20 +----------
 2 files changed, 36 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/amqp/default.nix

diff --git a/pkgs/development/python-modules/amqp/default.nix b/pkgs/development/python-modules/amqp/default.nix
new file mode 100644
index 000000000000..9b16ff6a80d5
--- /dev/null
+++ b/pkgs/development/python-modules/amqp/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchPypi, buildPythonPackage, pythonOlder
+# buildInputs
+, vine
+# checkInputs
+, pytest
+, case
+}:
+
+buildPythonPackage rec {
+  pname = "amqp";
+  version = "2.2.2";
+  disabled = pythonOlder "2.6";
+
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08nsr4mavmkdm6n23013lm1v81hhkhgrkdyqj2qljq7zsklsr8fb";
+  };
+
+  propagatedBuildInputs = [
+    vine
+  ];
+
+  checkInputs = [
+    pytest
+    case
+  ];
+
+  meta = with lib; {
+    description = "Low-level AMQP client for Python (fork of amqplib).";
+    homepage = "http://github.com/celery/py-amqp";
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f23c29b6470..60705b2997a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -493,25 +493,7 @@ in {
     };
   };
 
-  amqp = buildPythonPackage rec {
-    name = "amqp-${version}";
-    version = "2.1.4";
-    disabled = pythonOlder "2.6";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/a/amqp/${name}.tar.gz";
-      sha256 = "1ybywzkd840v1qvb1p2bs08js260vq1jscjg8182hv7bmwacqy0k";
-    };
-
-    buildInputs = with self; [ pytest case ];
-    propagatedBuildInputs = with self; [ vine ];
-
-    meta = {
-      homepage = https://github.com/celery/py-amqp;
-      description = "Python client for the Advanced Message Queuing Procotol (AMQP). This is a fork of amqplib which is maintained by the Celery project";
-      license = licenses.lgpl21;
-    };
-  };
+  amqp = callPackage ../development/python-modules/amqp {};
 
 
   amqplib = callPackage ../development/python-modules/amqplib {};
