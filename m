From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/39] ddt: 1.0.0 -> 1.1.1
Date: Tue, 12 Dec 2017 15:18:03 +0000
Message-ID: <32602.patch.1c3b39ff1ed5@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/1c3b39ff1ed5d18eaef2869d707a204f06978ce1
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ddt/default.nix            | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 17 +-------
 2 files changed, 41 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/ddt/default.nix

diff --git a/pkgs/development/python-modules/ddt/default.nix b/pkgs/development/python-modules/ddt/default.nix
new file mode 100644
index 000000000000..ecc11ef7d4c6
--- /dev/null
+++ b/pkgs/development/python-modules/ddt/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, codecov
+, coverage
+, flake8
+, nose
+, six
+, pyyaml
+, mock
+}:
+
+buildPythonPackage rec {
+  pname = "ddt";
+  version = "1.1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1c00ikkxr7lha97c81k938bzhgd4pbwamkjn0h4nkhr3xk00zp6n";
+  };
+
+  checkInputs = [
+    codecov
+    coverage
+    flake8
+    nose
+    six
+    pyyaml
+    mock
+  ];
+
+  meta = with lib;{
+    description = "Data-Driven/Decorated Tests, a library to multiply test cases";
+
+    homepage = https://github.com/txels/ddt;
+
+    license = licenses.mit;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc6a23bb189b..ce79d2df4a0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7557,22 +7557,7 @@ in {
     };
   };
 
-  ddt = buildPythonPackage (rec {
-    name = "ddt-1.0.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/d/ddt/${name}.tar.gz";
-      sha256 = "e24ecb7e2cf0bf43fa9d4255d3ae2bd0b7ce30b1d1b89ace7aa68aca1152f37a";
-    };
-
-    meta = {
-      description = "Data-Driven/Decorated Tests, a library to multiply test cases";
-
-      homepage = https://github.com/txels/ddt;
-
-      license = licenses.mit;
-    };
-  });
+  ddt = callPackage ../development/python-modules/ddt { };
 
   descartes = callPackage ../development/python-modules/descartes { };
 
