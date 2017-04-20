From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pybind11: init at 2.1.1
Date: Thu, 20 Apr 2017 20:26:03 +0000
Message-ID: <25065.patch.7241567b057d@nixpkgs.nixlore.dev>
In-Reply-To: <25065@nixpkgs.nixlore.dev>
References: <25065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25065/commits/7241567b057d5080b1b4c41284fefd34ad5b5d8a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/pybind11/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/pybind11/default.nix

diff --git a/pkgs/development/libraries/pybind11/default.nix b/pkgs/development/libraries/pybind11/default.nix
new file mode 100644
index 000000000000..b89358285b46
--- /dev/null
+++ b/pkgs/development/libraries/pybind11/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, python
+}:
+
+# This is a header-only package.
+
+# Note that there is also a package on PyPI.
+# That version is installable with buildPythonPackage / setuptools,
+# but it cannot run the tests.
+
+stdenv.mkDerivation rec {
+  pname = "pybind11";
+  version = "2.1.1";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    rev = "v2.1.1";
+    sha256 = "1qhnd1yr38zr71j01nnf992m3rbfghx9fdpqhqssm6zbdxlvkdqn";
+  };
+
+  buildInputs = [ cmake python.pkgs.pytest ];
+
+  meta = {
+    description = "Seamless operability between C++11 and Python";
+    homepage = https://github.com/wjakob/pybind11;
+    license = stdenv.lib.licenses.bsd3;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 690ca4c0bd43..4ac1143b0dc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15190,6 +15190,8 @@ with pkgs;
 
   pymol = callPackage ../applications/science/chemistry/pymol { };
 
+  pybind11 = callPackage ../development/libraries/pybind11 { };
+
   pybitmessage = callPackage ../applications/networking/instant-messengers/pybitmessage { };
 
   pythonmagick = callPackage ../applications/graphics/PythonMagick { };
