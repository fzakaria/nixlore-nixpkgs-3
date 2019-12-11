From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.caiman: init at 1.6.4
Date: Wed, 11 Dec 2019 06:55:55 +0000
Message-ID: <75482.patch.d0b30db4252b@nixpkgs.nixlore.dev>
In-Reply-To: <75482@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482/commits/d0b30db4252b2c5bfc47e6f1f6fd778c4d41f496
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/caiman/default.nix         | 107 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/development/python-modules/caiman/default.nix

diff --git a/pkgs/development/python-modules/caiman/default.nix b/pkgs/development/python-modules/caiman/default.nix
new file mode 100644
index 000000000000..7c50d446ea16
--- /dev/null
+++ b/pkgs/development/python-modules/caiman/default.nix
@@ -0,0 +1,107 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, bokeh
+, coverage
+, cython
+, ffmpeg
+, future
+, h5py
+, holoviews
+, imageio
+, ipykernel
+, ipython
+, ipyparallel
+, jupyter
+, matplotlib
+, mypy
+, nose
+, numpy
+, numpydoc
+, opencv3
+, peakutils
+, pims
+, pynwb
+, pyqt5
+, pyqtgraph
+, qt5
+, scikitimage
+, scikitlearn
+, scipy
+, tensorflow
+, tifffile
+, tk
+, tqdm
+, yapf
+}:
+
+qt5.mkDerivationWith buildPythonPackage rec {
+  pname = "caiman";
+  version = "1.6.4";
+
+  src = fetchFromGitHub {
+      owner = "flatironinstitute";
+      repo = pname;
+      rev = "v"+version;
+      sha256 = "12q5awr890pzpgpxfrf85034axwshv5bq9mxacrdc79278q4ghcc";
+  };
+
+  buildInputs = [
+    ffmpeg
+    qt5.qtbase
+  ];
+
+  separateDebugInfo = true;
+
+
+  # for some reason, in default check phase, gcc and g++ are called a 2nd time and recompile
+  # same programs. Tests fail as wrapQtAppsHook is not called
+
+  # both checkPhases below result in segmentation fault
+  # likewise, disabling tests and trying to `import caiman` in nix-shell also
+  # segfaults
+  # checkPhase = ''nosetests'';
+  checkPhase = ''python caimanmanager.py test'';
+
+  checkInputs = [
+    nose
+  ];
+
+  propagatedBuildInputs = [
+    bokeh
+    coverage
+    cython
+    future
+    h5py
+    holoviews
+    imageio
+    ipykernel
+    ipython
+    ipyparallel
+    jupyter
+    matplotlib
+    mypy
+    nose
+    numpy
+    numpydoc
+    opencv3
+    peakutils
+    pims
+    pynwb
+    pyqt5
+    pyqtgraph
+    scikitimage
+    scikitlearn
+    scipy
+    tensorflow
+    tifffile
+    tk
+    tqdm
+    yapf
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/flatironinstitute/caiman";
+    description = "Computational toolbox for large scale Calcium Imaging Analysis.";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ tbenst ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0c097b28a76..096138e2c487 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -499,6 +499,8 @@ in {
 
   cadquery = callPackage ../development/python-modules/cadquery { };
 
+  caiman = callPackage ../development/python-modules/caiman { };
+
   catalogue = callPackage ../development/python-modules/catalogue { };
 
   cdecimal = callPackage ../development/python-modules/cdecimal { };
