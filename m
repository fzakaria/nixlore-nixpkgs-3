From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] pythonPackages.lmfit: init at 0.9.11
Date: Mon, 05 Nov 2018 22:54:56 +0000
Message-ID: <49807.patch.12fee2d0bfd9@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/12fee2d0bfd9bc73329bcb5ea1e0e88b6d86aa5a
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lmfit/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/lmfit/default.nix

diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
new file mode 100644
index 000000000000..dd54135b54b1
--- /dev/null
+++ b/pkgs/development/python-modules/lmfit/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, six
+, numpy
+, scipy
+, asteval
+, uncertainties
+, pytest
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "lmfit";
+  version = "0.9.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f635c69fa67cd4d3daa1148f449abc2ff1e19adf5761b3eac7d314224d7506e2";
+  };
+
+  checkInputs = [ pytest nose ];
+  propagatedBuildInputs = [ six numpy scipy asteval uncertainties ];
+
+  checkPhase = ''
+    pytest tests
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Least-Squares Minimization with Bounds and Constraints";
+    homepage = https://lmfit.github.io/lmfit-py/;
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b13375d7556f..61957d6bf509 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -416,6 +416,8 @@ in {
     mpi = pkgs.openmpi;
   };
 
+  lmfit = callPackage ../development/python-modules/lmfit { };
+
   lmtpd = callPackage ../development/python-modules/lmtpd { };
 
   logster = callPackage ../development/python-modules/logster { };
