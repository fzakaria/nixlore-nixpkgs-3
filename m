From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pylxd: init at 2.2.10
Date: Thu, 09 Apr 2020 09:52:39 +0000
Message-ID: <84793.patch.d9403f5a9d64@nixpkgs.nixlore.dev>
In-Reply-To: <84793@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793/commits/d9403f5a9d64b56e041d195d7e86ffda61983321
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylxd/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylxd/default.nix

diff --git a/pkgs/development/python-modules/pylxd/default.nix b/pkgs/development/python-modules/pylxd/default.nix
new file mode 100644
index 000000000000..36dbf188abd0
--- /dev/null
+++ b/pkgs/development/python-modules/pylxd/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchPypi, pbr, dateutil, ws4py, requests-unixsocket, requests-toolbelt }:
+
+buildPythonPackage rec {
+  pname = "pylxd";
+  version = "2.2.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0apzvqa6wavn4b7ajj8xdvrd76dg8a5fr7kjv77mymsaqpy1a54v";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    dateutil
+    ws4py
+    requests-unixsocket
+    requests-toolbelt
+  ];
+
+  # tests require an old version of requests-mock that we do not have a package for
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Python library for interacting with the LXD REST API";
+    homepage = "https://pylxd.readthedocs.io/en/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ petabyteboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98a4feb176a7..390ddc80e4ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1204,6 +1204,8 @@ in {
 
   pylev = callPackage ../development/python-modules/pylev { };
 
+  pylxd = callPackage ../development/python-modules/pylxd { };
+
   pymatgen = callPackage ../development/python-modules/pymatgen { };
 
   pymatgen-lammps = callPackage ../development/python-modules/pymatgen-lammps { };
