From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pynwb: init at 1.3.0
Date: Thu, 09 Apr 2020 22:56:10 +0000
Message-ID: <84857.patch.b3e5029b251f@nixpkgs.nixlore.dev>
In-Reply-To: <84857@nixpkgs.nixlore.dev>
References: <84857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84857/commits/b3e5029b251fb518ca2767f063ec2d6f184b7d38
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynwb/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynwb/default.nix

diff --git a/pkgs/development/python-modules/pynwb/default.nix b/pkgs/development/python-modules/pynwb/default.nix
new file mode 100644
index 000000000000..4669739ee060
--- /dev/null
+++ b/pkgs/development/python-modules/pynwb/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, h5py
+, hdmf
+, numpy
+, pandas
+, python-dateutil
+}:
+
+buildPythonPackage rec {
+  pname = "pynwb";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ca7525dc0c569523c52d9b115a5009224103877630f30fd54a01811fdb24f58d";
+  };
+
+  propagatedBuildInputs = [
+    h5py
+    hdmf
+    numpy
+    pandas
+    python-dateutil
+  ];
+
+  meta = with lib; {
+    description = "Package for working with Neurodata stored in the NWB format";
+    homepage = https://github.com/NeurodataWithoutBorders/pynwb;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01e00b1c917b..234a223a029e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -925,6 +925,8 @@ in {
     mpi = pkgs.openmpi;
   };
 
+  pynwb = callPackage ../development/python-modules/pynwb { };
+
   python-baseconv = callPackage ../development/python-modules/python-baseconv { };
 
   pycognito = callPackage ../development/python-modules/pycognito { };
