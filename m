From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-packages.pyswip: init at 0.2.9
Date: Mon, 04 Nov 2019 23:07:28 +0000
Message-ID: <72803.patch.bf8834ff7e77@nixpkgs.nixlore.dev>
In-Reply-To: <72803@nixpkgs.nixlore.dev>
References: <72803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72803/commits/bf8834ff7e773fb8630ca58dd01e8ecbb8a6e6e1
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyswip/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyswip/default.nix

diff --git a/pkgs/development/python-modules/pyswip/default.nix b/pkgs/development/python-modules/pyswip/default.nix
new file mode 100644
index 000000000000..44101fe9a9d2
--- /dev/null
+++ b/pkgs/development/python-modules/pyswip/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestcov
+, pytest
+, swiProlog
+}:
+
+buildPythonPackage rec {
+  pname = "pyswip";
+  version = "0.2.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4591414006340ad8f033f9f0ee4c4c9151cd5a309ed19741a9c79b9ffce8b58e";
+  };
+
+  propagatedNativeBuildInputs = [ swiProlog ];
+  checkInputs = [ pytest pytestcov ];
+  postFixup = ''
+  set -o pipefail -o errexit
+  path="$(python -c 'import pyswip.core; print(pyswip.core._path)')"
+  home_dir="$(python -c 'import pyswip.core; print(pyswip.core.SWI_HOME_DIR)')"
+  find $out -name core.py | xargs -n 1 sed -i "s:(_path, SWI_HOME_DIR) = _findSwipl():(_path, SWI_HOME_DIR) = ('$path', '$home_dir'):"
+  '';
+
+  meta = with lib; {
+    description = "PySwip enables querying SWI-Prolog in your Python programs";
+    homepage = https://github.com/yuce/pyswip;
+    license = licenses.mit;
+    maintainers = [ maintainers.catern ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4478b4e39dbf..7a3ff8656af0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1062,6 +1062,8 @@ in {
 
   pystache = callPackage ../development/python-modules/pystache { };
 
+  pyswip = callPackage ../development/python-modules/pyswip { };
+
   pytesseract = callPackage ../development/python-modules/pytesseract { };
 
   pytest-click = callPackage ../development/python-modules/pytest-click { };
