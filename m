From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] pythonPackages.oyaml: init at 0.9
Date: Sat, 28 Dec 2019 09:25:14 +0000
Message-ID: <76597.patch.48a61b0d2584@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/48a61b0d258489d9ab1642f23b1de5b402b2bb90
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oyaml/default.nix          | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/oyaml/default.nix

diff --git a/pkgs/development/python-modules/oyaml/default.nix b/pkgs/development/python-modules/oyaml/default.nix
new file mode 100644
index 000000000000..8cbba809b2cd
--- /dev/null
+++ b/pkgs/development/python-modules/oyaml/default.nix
@@ -0,0 +1,32 @@
+{ buildPythonPackage
+, lib
+, fetchPypi
+
+# Python Packages
+, pyyaml
+}:
+
+buildPythonPackage rec {
+  pname = "oyaml";
+  version = "0.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0rqx5cg94i4c6sj7w90g1nriiws52dffxhq554f06x0j09j09683";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    pyyaml
+  ];
+
+  meta = {
+    description = "Python tool to find and list requirements of a Python project.";
+    homepage = "https://github.com/landscapeio/requirements-detector";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kamadorueda
+    ];
+  };
+}
