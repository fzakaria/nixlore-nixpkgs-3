From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] pythonPackages.nbdime: init at 1.0.3
Date: Mon, 05 Nov 2018 22:54:47 +0000
Message-ID: <49807.patch.01aee3b0f0c4@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/01aee3b0f0c4629efc180e27c4182d4abc08090e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nbdime/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/nbdime/default.nix

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
new file mode 100644
index 000000000000..80519f0e4c8a
--- /dev/null
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, backports_functools_lru_cache
+, backports-shutil-which
+, jinja2
+, notebook
+, GitPython
+, requests
+, tornado
+, colorama
+, six
+, nbformat
+, tabulate
+, mock
+, jsonschema
+, pytest
+, pytest-tornado5
+, pytest-timeout
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "nbdime";
+  version = "1.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "763f21816a5ab2cc720cdfbcc6073cf0dc611ed8ed592741cfc3916843433a47";
+  };
+
+  checkInputs = [ tabulate mock jsonschema pytest pytest-tornado5 pytest-timeout ];
+  propagatedBuildInputs = [ jinja2 notebook GitPython requests tornado colorama six nbformat ]
+  ++ stdenv.lib.optionals isPy27 [ backports_functools_lru_cache backports-shutil-which ];
+
+  meta = with stdenv.lib; {
+    description = "Diff and merge of Jupyter Notebooks";
+    homepage = http://jupyter.org;
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f7a112770d7..9e1263f21498 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -436,6 +436,8 @@ in {
 
   nbval = callPackage ../development/python-modules/nbval { };
 
+  nbdime = callPackage ../development/python-modules/nbdime { };
+
   nest-asyncio = callPackage ../development/python-modules/nest-asyncio { };
 
   neuron = pkgs.neuron.override {
