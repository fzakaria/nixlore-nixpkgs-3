From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.scikit-optimize: init at 0.6
Date: Thu, 11 Jul 2019 19:10:32 +0000
Message-ID: <64642.patch.a1c2a42b5a16@nixpkgs.nixlore.dev>
In-Reply-To: <64642@nixpkgs.nixlore.dev>
References: <64642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64642/commits/a1c2a42b5a167ef942a69a7d52aac2b8a13ec724
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scikit-optimize/default.nix               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-optimize/default.nix

diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
new file mode 100644
index 000000000000..f82dc947b066
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-optimize/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, scipy
+, scikitlearn
+, pyaml
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "scikit-optimize";
+  version = "0.6";
+
+  src = fetchFromGitHub {
+    owner = "scikit-optimize";
+    repo = "scikit-optimize";
+    rev = "v${version}";
+    sha256 = "1srbb20k8ddhpcfxwdflapfh6xfyrd3dnclcg3bsfq1byrcmv0d4";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    scikitlearn
+    pyaml
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  # remove --ignore at next release > 0.6
+  checkPhase = ''
+    pytest skopt --ignore skopt/tests/test_searchcv.py
+  '';
+
+  meta = with lib; {
+    description = "Sequential model-based optimization toolbox";
+    homepage = https://scikit-optimize.github.io/;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e7c1a54799b..e67a6851eb83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4312,6 +4312,8 @@ in {
 
   scikit-build = callPackage ../development/python-modules/scikit-build { };
 
+  scikit-optimize = callPackage ../development/python-modules/scikit-optimize { };
+
   scp = callPackage ../development/python-modules/scp {};
 
   seaborn = callPackage ../development/python-modules/seaborn { };
