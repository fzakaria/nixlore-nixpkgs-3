From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] pythonPackages.ipyleaflet: init at 0.9.1
Date: Mon, 05 Nov 2018 22:55:00 +0000
Message-ID: <49807.patch.651962665ef6@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/651962665ef6cec07b14f10809011f75d2f56286
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipyleaflet/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipyleaflet/default.nix

diff --git a/pkgs/development/python-modules/ipyleaflet/default.nix b/pkgs/development/python-modules/ipyleaflet/default.nix
new file mode 100644
index 000000000000..fcb04afd7daa
--- /dev/null
+++ b/pkgs/development/python-modules/ipyleaflet/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, xarray
+, traittypes
+, ipywidgets
+}:
+
+buildPythonPackage rec {
+  pname = "ipyleaflet";
+  version = "0.9.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "379b04e937e655ef35b3d41b56a29d4c4969c6d514749201aa9ffea400bd090c";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "jupyter-leaflet" ];
+  };
+
+  propagatedBuildInputs = [ xarray traittypes ipywidgets ];
+
+  postPatch = ''
+    touch LICENSE
+
+    sed -i "s/xarray>=0.10,<0.10.8/xarray/" setup.py
+  '';
+
+  # no tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A Jupyter widget for dynamic Leaflet maps";
+    homepage = https://github.com/jupyter-widgets/ipyleaflet;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 533bb5913d83..3a23a9039996 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2563,6 +2563,8 @@ in {
 
   ipykernel = callPackage ../development/python-modules/ipykernel { };
 
+  ipyleaflet = callPackage ../development/python-modules/ipyleaflet { };
+
   ipyparallel = callPackage ../development/python-modules/ipyparallel { };
 
   # Newer versions of IPython no longer support Python 2.7.
