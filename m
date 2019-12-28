From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] pythonPackages.pyjks: init a 19.0.0
Date: Sat, 28 Dec 2019 09:25:13 +0000
Message-ID: <76597.patch.ccc27222da79@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/ccc27222da7906805b97e7e6c8dd875338134c11
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjks/default.nix          | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyjks/default.nix

diff --git a/pkgs/development/python-modules/pyjks/default.nix b/pkgs/development/python-modules/pyjks/default.nix
new file mode 100644
index 000000000000..0708082600a2
--- /dev/null
+++ b/pkgs/development/python-modules/pyjks/default.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+
+# Python Dependencies
+, pythonPackages
+}:
+
+buildPythonPackage rec {
+  pname = "pyjks";
+  version = "19.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06h1cybsdj2wi0jf7igbr722xfm87crqn4g7m3bgrpxwi41b9rcw";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    pyasn1-modules
+    pycryptodomex
+    twofish
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Pure-Python Java Keystore (JKS) library";
+    homepage = "https://github.com/kurtbrose/pyjks";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kamadorueda
+    ];
+  };
+}
