From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] pythonPackages.requirements-detector: init at 0.6
Date: Sat, 28 Dec 2019 09:25:11 +0000
Message-ID: <76597.patch.2611ee4320cd@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/2611ee4320cddb09087936fcd24601d7c4a8be27
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requirements-detector/default.nix         | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/requirements-detector/default.nix

diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
new file mode 100644
index 000000000000..aaa31ff4042b
--- /dev/null
+++ b/pkgs/development/python-modules/requirements-detector/default.nix
@@ -0,0 +1,32 @@
+{ buildPythonPackage
+, lib
+, fetchPypi
+
+# Python Packages
+, astroid
+}:
+
+buildPythonPackage rec {
+  pname = "requirements-detector";
+  version = "0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0cc9s3c3p5w6ndwm0hmxj5mqr14n8niypqrjzwx6dhxpx0j4pg4z";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    astroid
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
