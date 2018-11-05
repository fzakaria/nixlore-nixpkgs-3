From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] pythonPackages.jupytext: init at 0.8.4
Date: Mon, 05 Nov 2018 22:54:54 +0000
Message-ID: <49807.patch.80bfba8625bd@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/80bfba8625bd2665a445d501c86b9af8e3f12c63
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupytext/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupytext/default.nix

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
new file mode 100644
index 000000000000..b7b86aa26333
--- /dev/null
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pytest
+, nbformat
+, mock
+, pyyaml
+, testfixtures
+, notebook
+}:
+
+buildPythonPackage rec {
+  pname = "jupytext";
+  version = "0.8.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0778a58bc45b0f96bd2559b51c3e451e8e52ef041e7d9c672d8b5595f662d0ce";
+  };
+
+  checkInputs = [ pytest notebook ];
+  propagatedBuildInputs = [ nbformat mock pyyaml testfixtures ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  # not all test files included with pypi release
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Jupyter notebooks as Markdown documents, Julia, Python or R scripts";
+    homepage = https://github.com/mwouts/jupytext;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a8aa587acf7..2eec448f00bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1806,6 +1806,8 @@ in {
 
   lightning = callPackage ../development/python-modules/lightning { };
 
+  jupytext = callPackage ../development/python-modules/jupytext { };
+
   jupyter = callPackage ../development/python-modules/jupyter { };
 
   jupyter_console = callPackage ../development/python-modules/jupyter_console { };
