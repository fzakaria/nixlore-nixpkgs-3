From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.meshio: init at 2.3.10
Date: Thu, 11 Jul 2019 22:00:06 +0000
Message-ID: <64643.patch.695f6ec21795@nixpkgs.nixlore.dev>
In-Reply-To: <64643@nixpkgs.nixlore.dev>
References: <64643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64643/commits/695f6ec21795d52a7fb340b7d04a8931a4712491
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meshio/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshio/default.nix

diff --git a/pkgs/development/python-modules/meshio/default.nix b/pkgs/development/python-modules/meshio/default.nix
new file mode 100644
index 000000000000..467dd7fa5d17
--- /dev/null
+++ b/pkgs/development/python-modules/meshio/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, h5py
+, lxml
+, netcdf4
+, pytest
+, requests
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "meshio";
+  version = "2.3.10";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "nschloe";
+    repo = "meshio";
+    rev = "v${version}";
+    sha256 = "090jiivxmsmqp1jlmhn8pxqwvr0p46l6nbrd5vmj6nq4v6a0lz90";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    h5py
+    lxml
+    netcdf4
+  ];
+
+  checkInputs = [
+    pytest
+    requests
+  ];
+
+  # 1-2 of each of these tests require network access so they are
+  # diabled. otherwise all test pass without issue
+  checkPhase = ''
+    pytest test --ignore=test/test_abaqus.py \
+                --ignore test/test_gmsh.py \
+                --ignore test/test_med.py \
+                --ignore test/test_vtk.py
+  '';
+
+  meta = with lib; {
+    description = "I/O for various mesh formats";
+    homepage = https://github.com/nschloe/meshio;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc4df40d3616..33ca1c55a476 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3386,6 +3386,8 @@ in {
 
   memory_profiler = callPackage ../development/python-modules/memory_profiler { };
 
+  meshio = callPackage ../development/python-modules/meshio { };
+
   metaphone = callPackage ../development/python-modules/metaphone { };
 
   mezzanine = callPackage ../development/python-modules/mezzanine { };
