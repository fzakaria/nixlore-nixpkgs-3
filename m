From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] pythonPackages.ipympl: init at 0.2.1
Date: Mon, 05 Nov 2018 22:55:01 +0000
Message-ID: <49807.patch.436bba0eda12@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/436bba0eda12880407d1bd1fadfb5b1fe0fa00a7
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipympl/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipympl/default.nix

diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
new file mode 100644
index 000000000000..f80a9d34fd4c
--- /dev/null
+++ b/pkgs/development/python-modules/ipympl/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, six
+, matplotlib
+, ipywidgets
+, ipykernel
+}:
+
+buildPythonPackage rec {
+  pname = "ipympl";
+  version = "0.2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "48ede51641bee78c32994cbd86b385714d61beb7d80c87f0cc1b70efb51dd5f5";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "jupyter-matplotlib" "@jupyter-widgets/jupyterlab-manager" ];
+  };
+
+  propagatedBuildInputs = [ six matplotlib ipywidgets ipykernel ];
+
+  meta = with stdenv.lib; {
+    description = "Matplotlib Jupyter Extension";
+    homepage = http://matplotlib.org;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a23a9039996..e9debc27681b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2565,6 +2565,8 @@ in {
 
   ipyleaflet = callPackage ../development/python-modules/ipyleaflet { };
 
+  ipympl = callPackage ../development/python-modules/ipympl { };
+
   ipyparallel = callPackage ../development/python-modules/ipyparallel { };
 
   # Newer versions of IPython no longer support Python 2.7.
