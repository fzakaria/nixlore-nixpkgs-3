From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackages.cq-editor: init at 0.1RC1
Date: Thu, 25 Jul 2019 15:09:06 +0000
Message-ID: <65378.patch.9350676138e9@nixpkgs.nixlore.dev>
In-Reply-To: <65378@nixpkgs.nixlore.dev>
References: <65378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65378/commits/9350676138e9e68ceb845552d258f3a28bbc9064
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cq-editor/default.nix      | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/cq-editor/default.nix

diff --git a/pkgs/development/python-modules/cq-editor/default.nix b/pkgs/development/python-modules/cq-editor/default.nix
new file mode 100644
index 000000000000..e6c596de0daa
--- /dev/null
+++ b/pkgs/development/python-modules/cq-editor/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cadquery
+, Logbook
+, qt5
+, pyqt5
+, pyparsing
+, pyqtgraph
+, spyder
+, pathpy
+, qtconsole
+, requests
+, pytest
+, pytest-xvfb
+, pytest-mock
+, pytestcov
+, pytest-repeat
+, pytest-qt
+}:
+
+buildPythonPackage rec {
+  pname = "cq-editor";
+  version = "0.1RC1";
+
+  src = fetchFromGitHub {
+    owner = "CadQuery";
+    repo = "CQ-editor";
+    rev = version;
+    sha256 = "0iwcpnj15s64k16948sakvkn1lb4mqwrhmbxk3r03bczs0z33zax";
+  };
+
+  propagatedBuildInputs = [
+    cadquery
+    Logbook
+    pyqt5
+    pyparsing
+    pyqtgraph
+    spyder
+    pathpy
+    qtconsole
+    requests
+  ];
+
+  checkInputs = [
+    pytest
+    pytest-xvfb
+    pytest-mock
+    pytestcov
+    pytest-repeat
+    pytest-qt
+  ];
+
+  checkPhase = ''
+    pytest --no-xvfb
+  '';
+
+  # requires X server
+  doCheck = false;
+
+  meta = with lib; {
+    description = "CadQuery GUI editor based on PyQT";
+    homepage = https://github.com/CadQuery/CQ-editor;
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 658870b82e6e..7b315333d5f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -476,6 +476,8 @@ in {
 
   cozy = callPackage ../development/python-modules/cozy { };
 
+  cq-editor = callPackage ../development/python-modules/cq-editor { };
+
   curio = callPackage ../development/python-modules/curio { };
 
   dendropy = callPackage ../development/python-modules/dendropy { };
