From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] pythonPackages.jupyterlab-latex: init at 0.4.1
Date: Mon, 05 Nov 2018 22:54:57 +0000
Message-ID: <49807.patch.8285c060b820@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/8285c060b820198c1e0a38c8097fdc6f192b5bef
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyterlab-latex/default.nix              | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterlab-latex/default.nix

diff --git a/pkgs/development/python-modules/jupyterlab-latex/default.nix b/pkgs/development/python-modules/jupyterlab-latex/default.nix
new file mode 100644
index 000000000000..c10b5a09a01a
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab-latex/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, notebook
+, pythonOlder
+, texlive
+}:
+
+buildPythonPackage rec {
+  pname = "jupyterlab_latex";
+  version = "0.4.1";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a1abd43f6d5b28f2c52164e80e6fe6ff93f0558472cbbac9927647a1887ee269";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "@jupyterlab/latex" ];
+  };
+
+  propagatedBuildInputs = [ notebook texlive.combined.scheme-full ];
+
+  postPatch = ''
+   touch LICENSE
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A Jupyter Notebook server extension which acts as an endpoint for LaTeX.";
+    homepage = http://jupyter.org;
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61957d6bf509..533bb5913d83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1816,6 +1816,10 @@ in {
 
   jupyter_console = callPackage ../development/python-modules/jupyter_console { };
 
+  jupyterlab-git = callPackage ../development/python-modules/jupyterlab-git { };
+
+  jupyterlab-latex = callPackage ../development/python-modules/jupyterlab-latex { };
+
   jupyterlab_launcher = callPackage ../development/python-modules/jupyterlab_launcher { };
 
   jupyterlab = callPackage ../development/python-modules/jupyterlab {};
