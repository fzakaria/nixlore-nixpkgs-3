From: "pandaman64" <kointosudesuyo@infoseek.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python: qiskit-aer: init at 0.1.1
Date: Wed, 20 Feb 2019 01:00:13 +0000
Message-ID: <56078.patch.a01e91f0438c@nixpkgs.nixlore.dev>
In-Reply-To: <56078@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078/commits/a01e91f0438c8835bb5222e4d0a60ecfae30f666
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-aer/default.nix     | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/qiskit-aer/default.nix

diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
new file mode 100644
index 000000000000..fd309cc35cad
--- /dev/null
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, isPy3k
+, buildPythonPackage
+, fetchFromGitHub
+, cmake
+, blas
+, liblapack
+, scikit-build
+, cython
+, numpy
+, qiskit-terra
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "qiskit-aer";
+  version = "0.1.1";
+
+  disabled = !isPy3k;
+
+  # PyPI has only binary wheels
+  src = fetchFromGitHub {
+    owner = "Qiskit";
+    repo = "qiskit-aer";
+    rev = "21fdd7e7503dc8ac7dfaee24b927f26d1eff42f8";
+    sha256 = "1p4w1jg6sl9xvmp98nrn5s6drp1rcl67vzi5xdh639kf498y49nz";
+  };
+
+  buildInputs = [
+    scikit-build
+    cython
+    cmake
+    blas
+    liblapack
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  checkInputs = [
+    qiskit-terra
+  ];
+
+  checkPhase = "${python.interpreter} -m unittest discover -s test";
+
+  meta = {
+    description = "A high performance simulator for quantum circuits that includes noise models";
+    homepage    = https://github.com/Qiskit/qiskit-aer;
+    license     = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandaman
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf624787722e..c3d5e5c58982 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5273,6 +5273,8 @@ in {
 
   qiskit = callPackage ../development/python-modules/qiskit { };
 
+  qiskit-aer = callPackage ../development/python-modules/qiskit-aer { };
+
   qasm2image = callPackage ../development/python-modules/qasm2image { };
 
   simpy = callPackage ../development/python-modules/simpy { };
