From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyshark: init at 0.4.2.9
Date: Thu, 09 Apr 2020 09:52:40 +0000
Message-ID: <84793.patch.a295c9dc494d@nixpkgs.nixlore.dev>
In-Reply-To: <84793@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793/commits/a295c9dc494d33807778b83046a80e02f184fa56
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyshark/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyshark/default.nix

diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
new file mode 100644
index 000000000000..87753df37f56
--- /dev/null
+++ b/pkgs/development/python-modules/pyshark/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, py, lxml, pytest }:
+
+buildPythonPackage rec {
+  pname = "pyshark";
+  version = "0.4.2.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1l7dsxyxm1diqq15mfqy7qaf9vzpgqbkn46yffskr88j1jyv3gz7";
+  };
+
+  propagatedBuildInputs = [
+    py
+    lxml
+    pytest
+  ];
+
+  meta = with lib; {
+    description = "Python wrapper for tshark, allowing python packet parsing using wireshark dissectors";
+    homepage = "https://github.com/KimiNewt/pyshark/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ petabyteboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 390ddc80e4ee..a9030c8f64ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1251,6 +1251,8 @@ in {
 
   pyscreenshot = callPackage ../development/python-modules/pyscreenshot { };
 
+  pyshark = callPackage ../development/python-modules/pyshark { };
+
   pyside = callPackage ../development/python-modules/pyside {
     inherit (pkgs) mesa;
   };
