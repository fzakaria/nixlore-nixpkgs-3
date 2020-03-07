From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fastai: init at 1.0.60
Date: Sat, 07 Mar 2020 17:35:51 +0000
Message-ID: <81999.patch.0f4173c53c7b@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/0f4173c53c7befb2d65c070d8ebfcd85a4b9ddef
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastai/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastai/default.nix

diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
new file mode 100644
index 000000000000..99addede3869
--- /dev/null
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchPypi, buildPythonPackage, pythonOlder
+, bottleneck, fastprogress, beautifulsoup4, matplotlib, numexpr, numpy
+, nvidia-ml-py3, pandas, packaging, pillow, pyyaml, requests, scipy, pytorch
+, spacy, torchvision, scikitimage, dataclasses
+, pytest, pytestrunner, coverage, distro, ipython, jupyter, nbconvert, nbdime
+, nbformat, notebook, responses, traitlets }:
+
+buildPythonPackage rec {
+  pname = "fastai";
+  version = "1.0.60";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1h96nkn02zbn6qd2nkfxkhbx6jspgj9y7d9cx6p645573f2cajza";
+  };
+
+  # pynvx - darwin
+  propagatedBuildInputs = [
+    bottleneck fastprogress beautifulsoup4 matplotlib numexpr numpy
+    nvidia-ml-py3 pandas packaging pillow pyyaml requests scipy pytorch spacy
+    torchvision scikitimage
+  ] ++ stdenv.lib.optional (pythonOlder "3.7") dataclasses;
+
+  dontUseSetuptoolsCheck = true;
+
+  checkInputs = [
+    pytest pytestrunner
+    coverage distro ipython jupyter nbconvert nbdime nbformat notebook responses
+    traitlets
+  ];
+
+  meta = with stdenv.lib; {
+    description = "The fastai deep learning library";
+    homepage = "https://github.com/fastai/fastai";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d97e0e975457..399216b65563 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3501,6 +3501,8 @@ in {
 
   fastimport = callPackage ../development/python-modules/fastimport { };
 
+  fastai = callPackage ../development/python-modules/fastai { };
+
   fastcore = callPackage ../development/python-modules/fastai/core.nix { };
 
   fastpair = callPackage ../development/python-modules/fastpair { };
