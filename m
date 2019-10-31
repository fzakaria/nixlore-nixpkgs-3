From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3packages.stytra: init at 0.8.26
Date: Thu, 31 Oct 2019 18:51:54 +0000
Message-ID: <72377.patch.78d383daa8d6@nixpkgs.nixlore.dev>
In-Reply-To: <72377@nixpkgs.nixlore.dev>
References: <72377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72377/commits/78d383daa8d6c4d320b8ccdfb83f214b7fe89b53
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stytra/arrayqueues.nix     | 28 +++++++
 .../python-modules/stytra/colorspacious.nix   | 26 ++++++
 .../python-modules/stytra/default.nix         | 82 +++++++++++++++++++
 .../python-modules/stytra/flammkuchen.nix     | 35 ++++++++
 .../python-modules/stytra/lightparam.nix      | 28 +++++++
 .../python-modules/stytra/qimage2ndarray.nix  | 32 ++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 7 files changed, 233 insertions(+)
 create mode 100644 pkgs/development/python-modules/stytra/arrayqueues.nix
 create mode 100644 pkgs/development/python-modules/stytra/colorspacious.nix
 create mode 100644 pkgs/development/python-modules/stytra/default.nix
 create mode 100644 pkgs/development/python-modules/stytra/flammkuchen.nix
 create mode 100644 pkgs/development/python-modules/stytra/lightparam.nix
 create mode 100644 pkgs/development/python-modules/stytra/qimage2ndarray.nix

diff --git a/pkgs/development/python-modules/stytra/arrayqueues.nix b/pkgs/development/python-modules/stytra/arrayqueues.nix
new file mode 100644
index 000000000000..3d7562f91f6a
--- /dev/null
+++ b/pkgs/development/python-modules/stytra/arrayqueues.nix
@@ -0,0 +1,28 @@
+{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "arrayqueues";
+  version = "1.2.0b0";
+  disabled = !isPy3k;
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version;
+    format = "wheel";
+    python = "py3";
+    sha256 = "56765037b3879ccc26a793c01c06ad87c628eb42de1700ac2b8b721b0fada50f";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  meta = {
+    homepage = "https://github.com/portugueslab/arrayqueues";
+    description = "Multiprocessing queues for numpy arrays using shared memory";
+    license = lib.licenses.mit;
+    maintainer = with lib.maintainers; [ tbenst ];
+  };
+}
diff --git a/pkgs/development/python-modules/stytra/colorspacious.nix b/pkgs/development/python-modules/stytra/colorspacious.nix
new file mode 100644
index 000000000000..1c8b01f1aec8
--- /dev/null
+++ b/pkgs/development/python-modules/stytra/colorspacious.nix
@@ -0,0 +1,26 @@
+{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "colorspacious";
+  version = "1.1.2";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version;
+    format = "wheel";
+    sha256 = "c78befa603cea5dccb332464e7dd29e96469eebf6cd5133029153d1e69e3fd6f";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  meta = {
+    homepage = "https://github.com/njsmith/colorspacious";
+    description = "A powerful, accurate, and easy-to-use Python library for doing colorspace conversions ";
+    license = lib.licenses.mit;
+    maintainer = with lib.maintainers; [ tbenst ];
+  };
+}
diff --git a/pkgs/development/python-modules/stytra/default.nix b/pkgs/development/python-modules/stytra/default.nix
new file mode 100644
index 000000000000..7fe99c41cb3b
--- /dev/null
+++ b/pkgs/development/python-modules/stytra/default.nix
@@ -0,0 +1,82 @@
+{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k, callPackage
+, opencv3
+, pyqt5
+, pyqtgraph
+, numpy
+, scipy
+, numba
+, pandas
+, tables
+, git
+, ffmpeg
+, scikitimage
+, matplotlib
+, qdarkstyle
+, GitPython
+, anytree
+, pims
+, imageio
+, imageio-ffmpeg
+, av
+, nose
+, pytest
+, pyserial
+}:
+
+buildPythonPackage rec {
+  pname = "stytra";
+  version = "0.8.26";
+  disabled = !isPy3k;
+
+  arrayqueues = callPackage ./arrayqueues.nix {};
+  colorspacious = callPackage ./colorspacious.nix {};
+  qimage2ndarray = callPackage ./qimage2ndarray.nix {};
+  flammkuchen = callPackage ./flammkuchen.nix {};
+  lightparam = callPackage ./lightparam.nix {};
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "81842a957e3114230c2d628f64325cd89d166913b68c3f802c89282f40918587";
+  };
+  doCheck = false;
+  checkInputs = [
+    nose
+    pytest
+    pyserial
+  ];
+
+
+  propagatedBuildInputs = [
+    opencv3
+    pyqt5
+    pyqtgraph
+    numpy
+    scipy
+    numba
+    pandas
+    tables
+    git
+    ffmpeg
+    scikitimage
+    matplotlib
+    qdarkstyle
+    GitPython
+    anytree
+    qimage2ndarray
+    flammkuchen
+    pims
+    colorspacious
+    lightparam
+    imageio
+    imageio-ffmpeg
+    arrayqueues
+    av
+  ];
+
+  meta = {
+    homepage = "https://github.com/portugueslab/stytra";
+    description = "A modular package to control stimulation and track behaviour";
+    license = lib.licenses.gpl3;
+    maintainer = with lib.maintainers; [ tbenst ];
+  };
+}
diff --git a/pkgs/development/python-modules/stytra/flammkuchen.nix b/pkgs/development/python-modules/stytra/flammkuchen.nix
new file mode 100644
index 000000000000..a79ccbc468d2
--- /dev/null
+++ b/pkgs/development/python-modules/stytra/flammkuchen.nix
@@ -0,0 +1,35 @@
+{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k
+, numpy
+, scipy
+, tables
+, pandas
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "flammkuchen";
+  version = "0.9.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e9aab9b229ace70d879b85618a9ce0e88dd6ce35d4dbcdfd60c6b61c33a1b4fb";
+  };
+
+  checkInputs = [
+    nose
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    tables
+    pandas
+  ];
+
+  meta = {
+    homepage = "https://github.com/portugueslab/flammkuchen";
+    description = "Flexible HDF5 saving/loading library forked from deepdish (University of Chicago) and maintained by the Portugues lab";
+    license = lib.licenses.bsd3;
+    maintainer = with lib.maintainers; [ tbenst ];
+  };
+}
diff --git a/pkgs/development/python-modules/stytra/lightparam.nix b/pkgs/development/python-modules/stytra/lightparam.nix
new file mode 100644
index 000000000000..6b3ee37168f8
--- /dev/null
+++ b/pkgs/development/python-modules/stytra/lightparam.nix
@@ -0,0 +1,28 @@
+{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "lightparam";
+  version = "0.3.7";
+  disabled = !isPy3k;
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version;
+    format = "wheel";
+    python = "py3";
+    sha256 = "53d5d5b225bac27bc14929c9ad4e51ece4f692813dd367f317fb1586145d93f1";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  meta = {
+    homepage = "https://github.com/portugueslab/lightparam";
+    description = "Another attempt at parameters in Python";
+    license = lib.licenses.mit;
+    maintainer = with lib.maintainers; [ tbenst ];
+  };
+}
diff --git a/pkgs/development/python-modules/stytra/qimage2ndarray.nix b/pkgs/development/python-modules/stytra/qimage2ndarray.nix
new file mode 100644
index 000000000000..9074f420bfeb
--- /dev/null
+++ b/pkgs/development/python-modules/stytra/qimage2ndarray.nix
@@ -0,0 +1,32 @@
+{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k
+, numpy
+, pyqt5
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "qimage2ndarray";
+  version = "1.8";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7b9eb08a9be27f5439289d90d7d5a5942aad403d5634fe336eb915678c65db48";
+  };
+
+  checkInputs = [
+    nose
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    pyqt5
+  ];
+
+  meta = {
+    homepage = "https://github.com/hmeine/qimage2ndarray";
+    description = "A small python extension for quickly converting between QImages and numpy.ndarrays (in both directions)";
+    license = lib.licenses.bsd3;
+    maintainer = with lib.maintainers; [ tbenst ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43f5d33a7870..06aa23405330 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1257,6 +1257,8 @@ in {
 
   stumpy = callPackage ../development/python-modules/stumpy { };
 
+  stytra = callPackage ../development/python-modules/stytra { };
+
   sumo = callPackage ../development/python-modules/sumo { };
 
   supervise_api = callPackage ../development/python-modules/supervise_api { };
