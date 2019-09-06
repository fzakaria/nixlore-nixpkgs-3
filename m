From: "Brian Lewis" <brianburkelewis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pygam: init at 0.8.0
Date: Fri, 06 Sep 2019 20:25:36 +0000
Message-ID: <68222.patch.ad5f497bf552@nixpkgs.nixlore.dev>
In-Reply-To: <68222@nixpkgs.nixlore.dev>
References: <68222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68222/commits/ad5f497bf55201b4a5790282752675c00a6b081c
X-GitHub-Login: tetraptych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygam/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygam/default.nix

diff --git a/pkgs/development/python-modules/pygam/default.nix b/pkgs/development/python-modules/pygam/default.nix
new file mode 100644
index 000000000000..d66b3f50d6f9
--- /dev/null
+++ b/pkgs/development/python-modules/pygam/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy27
+, numpy
+, pandas
+, progressbar2
+, scipy
+, future
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pygam";
+  version = "0.8.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0rli8w0fgfr6mxk5cx3n6i5zafi1j0abl2nslrrdxzmjm2p03bjw";
+  };
+
+  # NOTE: future is listed in install_requires, even for Python 3
+  propagatedBuildInputs = [ numpy pandas progressbar2 scipy future ];
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    cd pygam/tests
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "A Python implementation of Generalized Additive Models";
+    homepage = "https://github.com/dswah/pyGAM";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8aecd2f07e17..b71155ca5fcf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -919,6 +919,8 @@ in {
 
   pyftdi = callPackage ../development/python-modules/pyftdi { };
 
+  pygam = callPackage ../development/python-modules/pygam { };
+
   pygame = callPackage ../development/python-modules/pygame { };
 
   pygbm = callPackage ../development/python-modules/pygbm { };
