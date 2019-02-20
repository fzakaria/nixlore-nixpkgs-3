From: "pandaman64" <kointosudesuyo@infoseek.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python: qiskit-terra: init at 0.7.0
Date: Wed, 20 Feb 2019 01:00:14 +0000
Message-ID: <56078.patch.d3012ffe0728@nixpkgs.nixlore.dev>
In-Reply-To: <56078@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078/commits/d3012ffe07287a9ea9fc554f099cc39efe0fbbeb
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-terra/default.nix   | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/qiskit-terra/default.nix

diff --git a/pkgs/development/python-modules/qiskit-terra/default.nix b/pkgs/development/python-modules/qiskit-terra/default.nix
new file mode 100644
index 000000000000..fbbf09c7ef2a
--- /dev/null
+++ b/pkgs/development/python-modules/qiskit-terra/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, isPy3k
+, buildPythonPackage
+, fetchPypi
+, jsonschema
+, marshmallow
+, marshmallow-polyfield
+, networkx
+, numpy
+, pillow
+, ply
+, psutil
+, requests
+, requests_ntlm
+, scipy
+, sympy
+, IBMQuantumExperience
+, vcrpy
+, jupyter
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "qiskit-terra";
+  version = "0.7.0";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9cc57da08896627d0f34cf6ae76bd3358a5e6e155f612137ff343dd787134720";
+  };
+
+  propagatedBuildInputs = [
+    jsonschema
+    marshmallow
+    marshmallow-polyfield
+    networkx
+    numpy
+    pillow
+    ply
+    psutil
+    requests
+    requests_ntlm
+    scipy
+    sympy
+    IBMQuantumExperience
+  ];
+
+  checkInputs = [
+    vcrpy
+    jupyter
+  ];
+
+  checkPhase = "QISKIT_TESTS=skip_online ${python.interpreter} -m unittest discover -s test";
+
+  meta = {
+    description = "A library for creating, manipulating, and executing quantum circuits";
+    homepage = https://github.com/Qiskit/qiskit-terra;
+
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandaman
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3d5e5c58982..810533b0da0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5275,6 +5275,8 @@ in {
 
   qiskit-aer = callPackage ../development/python-modules/qiskit-aer { };
 
+  qiskit-terra = callPackage ../development/python-modules/qiskit-terra { };
+
   qasm2image = callPackage ../development/python-modules/qasm2image { };
 
   simpy = callPackage ../development/python-modules/simpy { };
