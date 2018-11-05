From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] pythonPackages.pythreejs: init at 2.0.2
Date: Mon, 05 Nov 2018 22:54:49 +0000
Message-ID: <49807.patch.b2d12cbd8d55@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/b2d12cbd8d555337fe2e27003abe3c6b412fc17b
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythreejs/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythreejs/default.nix

diff --git a/pkgs/development/python-modules/pythreejs/default.nix b/pkgs/development/python-modules/pythreejs/default.nix
new file mode 100644
index 000000000000..ed28a4f9ab68
--- /dev/null
+++ b/pkgs/development/python-modules/pythreejs/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, numpy
+, ipydatawidgets
+, ipywidgets
+, pytest
+, nbval
+}:
+
+buildPythonPackage rec {
+  pname = "pythreejs";
+  version = "2.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fa7b787f29006a89b8cc5450319756b92304317bb17d4125ccf89c51a3da3c5c";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "jupyter-threejs" ];
+  };
+
+  propagatedBuildInputs = [ numpy ipydatawidgets ipywidgets ];
+
+  meta = with stdenv.lib; {
+    description = "Interactive 3d graphics for the Jupyter notebook, using Three.js from Jupyter interactive widgets";
+    homepage = https://github.com/jupyter-widgets/pythreejs;
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea8834629332..14096d228bf9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2574,6 +2574,8 @@ in {
 
   pythonIRClib = callPackage ../development/python-modules/pythonirclib { };
 
+  pythreejs = callPackage ../development/python-modules/pythreejs { };
+
   iso-639 = callPackage ../development/python-modules/iso-639 {};
 
   iso3166 = callPackage ../development/python-modules/iso3166 {};
