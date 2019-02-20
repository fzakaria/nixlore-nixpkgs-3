From: "pandaman64" <kointosudesuyo@infoseek.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Wed, 20 Feb 2019 01:00:15 +0000
Message-ID: <56078.patch.8d89c741ffeb@nixpkgs.nixlore.dev>
In-Reply-To: <56078@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078/commits/8d89c741ffeb209a9820cd06bd8318876fe24003
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit/default.nix         | 51 +++++--------------
 .../python-modules/qiskit/no-override.patch   | 22 ++++++++
 2 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/python-modules/qiskit/no-override.patch

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 1938cb37c75a..f66bf9ef0352 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -2,59 +2,36 @@
 , isPy3k
 , buildPythonPackage
 , fetchPypi
-, numpy
-, scipy
-, sympy
-, matplotlib
-, networkx
-, ply
-, pillow
-, cffi
-, requests
-, requests_ntlm
-, IBMQuantumExperience
-, jsonschema
-, psutil
-, cmake
-, llvmPackages 
+, qiskit-aer
+, qiskit-terra
+, python
 }:
 
 buildPythonPackage rec {
   pname = "qiskit";
-  version = "0.6.1";
+  version = "0.7.3";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "601e8db4db470593b94a32495c6e90e2db11a9382817a34584520573a7b8cc38";
+    sha256 = "63e7a7c3033fe955d715cc825b3fb61d27c25ad66e1761493ca2243b5dbfb4f9";
   };
 
-  buildInputs = [ cmake ]
-    ++ stdenv.lib.optional stdenv.isDarwin llvmPackages.openmp;
+  patches = [
+    # Qiskit overrides the installation to deal with misconfiguration of dependency,
+    # but we don't need it as Nix tracks the right dependency
+    ./no-override.patch
+  ];
 
   propagatedBuildInputs = [
-    numpy
-    matplotlib
-    networkx
-    ply
-    scipy
-    sympy
-    pillow
-    cffi
-    requests
-    requests_ntlm
-    IBMQuantumExperience
-    jsonschema
-    psutil
+    qiskit-aer
+    qiskit-terra
   ];
 
-  # Pypi's tarball doesn't contain tests
-  doCheck = false;
-
   meta = {
-    description = "Quantum Software Development Kit for writing quantum computing experiments, programs, and applications";
-    homepage    = https://github.com/QISKit/qiskit-terra;
+    description = "Software for developing quantum computing programs";
+    homepage    = https://github.com/Qiskit/qiskit;
     license     = stdenv.lib.licenses.asl20;
     maintainers = with stdenv.lib.maintainers; [
       pandaman
diff --git a/pkgs/development/python-modules/qiskit/no-override.patch b/pkgs/development/python-modules/qiskit/no-override.patch
new file mode 100644
index 000000000000..4e85730f9ddb
--- /dev/null
+++ b/pkgs/development/python-modules/qiskit/no-override.patch
@@ -0,0 +1,22 @@
+--- a/setup.py
++++ b/setup.py
+@@ -92,18 +92,4 @@ setup(
+     install_requires=requirements,
+     include_package_data=True,
+     python_requires=">=3.5",
+-    # qiskit 0.7 metapackage has a bug for which qiskit 0.6.1 cannot correctly
+-    # upgrade to 0.7: some Terra files are deleted when removing qiskit 0.6.1
+-    # before installing qiskit 0.7 but after installing its dependencies. More
+-    # detailed info is provided at:
+-    # https://github.com/Qiskit/qiskit/issues/27#issue-396844438
+-    # https://github.com/Qiskit/qiskit/issues/27#issuecomment-455598103
+-    #
+-    # The fix overrides 'install' and 'develop' setuptools commands to force
+-    # reinstalling 'qiskit-terra' after installation to restore the missing files.
+-    #
+-    # For this fix to work, we cannot distribute a wheel version of the metapackage
+-    # (which does not provide any advantage right now). We can remove the fix once
+-    # we don't support updating from 0.6.
+-    cmdclass=_COMMANDS
+ )
+
