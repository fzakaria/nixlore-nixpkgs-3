From: "Melanie Sigl" <melanie.sigl@fau.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.missingno: init at 0.4.2
Date: Tue, 22 Oct 2019 21:08:17 +0000
Message-ID: <71717.patch.91ebe8a874ce@nixpkgs.nixlore.dev>
In-Reply-To: <71717@nixpkgs.nixlore.dev>
References: <71717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71717/commits/91ebe8a874ce40c90a4d9c30019057fb3443100e
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/missingno/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/missingno/default.nix

diff --git a/pkgs/development/python-modules/missingno/default.nix b/pkgs/development/python-modules/missingno/default.nix
new file mode 100644
index 000000000000..a1594177aceb
--- /dev/null
+++ b/pkgs/development/python-modules/missingno/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, matplotlib
+, scipy
+, seaborn
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "missingno";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "ResidentMario";
+    repo = pname;
+    rev = version;
+    sha256 = "0wxhj7qm2fcaiprdjfrx9p8nikc10qhivf7rzwi04r6mrzyi0i9x";
+  };
+
+  propagatedBuildInputs = [
+    matplotlib
+    scipy
+    seaborn
+  ];
+
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+  pytest tests/util_tests.py -k 'not cutoff'
+  '';
+
+  meta = with lib; {
+    description = "Missing data visualization module for Python.";
+    homepage = https://github.com/ResidentMario/missingno;
+    maintainers = with maintainers; [ melsigl ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36c5c36ddc71..7968fb8767c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2602,6 +2602,8 @@ in {
 
   misaka = callPackage ../development/python-modules/misaka {};
 
+  missingno = callPackage ../development/python-modules/missingno { };
+
   mlrose = callPackage ../development/python-modules/mlrose { };
 
   mt-940 = callPackage ../development/python-modules/mt-940 { };
