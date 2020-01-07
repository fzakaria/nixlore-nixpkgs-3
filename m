From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pytorch-lightning: init at 0.5.3.2
Date: Tue, 07 Jan 2020 00:29:48 +0000
Message-ID: <77155.patch.27d0518c6342@nixpkgs.nixlore.dev>
In-Reply-To: <77155@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155/commits/27d0518c634216443e003d863ae8a5ef0ff67f21
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytorch-lightning/default.nix             | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-lightning/default.nix

diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
new file mode 100644
index 000000000000..7965ccc6161b
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, isPy3k
+, scikitlearn
+, tqdm
+, numpy
+, pytorch
+, torchvision
+, pandas
+, test-tube
+, future
+, coverage
+, pytest
+, mlflow
+}:
+
+buildPythonPackage rec {
+  pname = "pytorch-lightning";
+  version = "0.5.3.2";
+
+  disabled = !isPy3k; # requires python version >=3.6
+
+  src = fetchFromGitHub {
+    owner = "williamFalcon";
+    repo = pname;
+    rev = version;
+    sha256 = "0vws85dkw2df243fgsh7c8vz9l33a57gvf6lchzb0h2v16q4h2hm";
+  };
+
+
+  # comet_ml not currently available in nixpkgs
+  # not required for pytorch-lightning
+  patchPhase = ''
+    substituteInPlace requirements.txt \
+      --replace "tqdm==4.35.0" "tqdm" \
+      --replace "numpy==1.16.4" "numpy" \
+      --replace "scikit-learn==0.20.2" "scikit-learn" \
+      --replace "torchvision>=0.3.0" "torchvision"
+    substituteInPlace pytorch_lightning/logging/__init__.py \
+      --replace "from .comet_logger import CometLogger" ""
+    rm pytorch_lightning/logging/comet_logger.py
+  '';
+    
+  propagatedBuildInputs = [
+    scikitlearn
+    tqdm
+    numpy
+    pytorch
+    torchvision
+    pandas
+    test-tube
+    future
+  ];
+  
+  # lots of network access needed: https://gist.github.com/09b804918e5ca4b7dc55bb28ca4597f5
+  doCheck = true;
+
+  checkPhase = ''
+    py.test pytorch_lightning tests pl_examples -v --doctest-modules -k not test_running_test_pretrained_model -k not test_cpu_restore_training
+  '';
+
+  
+  checkInputs = [
+    # mlflow
+    coverage
+    pytest
+  ];
+
+  meta = with lib; {
+    description = "PyTorch Lightning is the lightweight PyTorch wrapper for ML researchers";
+    homepage = https://github.com/williamFalcon/pytorch-lightning;
+    license = licenses.asl20;
+    maintainers = [ maintainers.tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7ca91d11412..01a7c40abe90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1309,6 +1309,8 @@ in {
 
   pytimeparse =  callPackage ../development/python-modules/pytimeparse { };
 
+  pytorch-lightning = callPackage ../development/python-modules/pytorch-lightning { };
+
   pytricia =  callPackage ../development/python-modules/pytricia { };
 
   pytrends = callPackage ../development/python-modules/pytrends { };
