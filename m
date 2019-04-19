From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pikepdf: init at 1.2.0
Date: Fri, 19 Apr 2019 23:13:20 +0000
Message-ID: <59908.patch.7f6f06311815@nixpkgs.nixlore.dev>
In-Reply-To: <59908@nixpkgs.nixlore.dev>
References: <59908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59908/commits/7f6f06311815874ae96997f8253155ed3cbfcf6d
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pikepdf/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pikepdf/default.nix

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
new file mode 100644
index 000000000000..0b423365f2f7
--- /dev/null
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, buildPythonPackage, python3Packages, fetchPypi, qpdf, pythonOlder }:
+
+
+buildPythonPackage rec {
+  pname = "pikepdf";
+  version = "1.2.0";
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1rhp66j091px0jvlx817h8csadkmvg26l3y98ccs5cd06xh6ly2p";
+  };
+
+  buildInputs = with python3Packages; [ defusedxml lxml qpdf pybind11
+                                        setuptools setuptools_scm
+                                      ];
+  checkInputs = with python3Packages; [ nose pytest hypothesis pillow ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "setuptools_scm_git_archive" ""
+  '';
+
+  preConfigure = ''
+    mkdir tmp
+    export HOME=tmp
+  '';
+
+  checkPhase = ''
+    ${python3Packages.python.interpreter} -m pytest
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Read and write PDFs with Python, powered by qpdf";
+    homepage = https://github.com/pikepdf/pikepdf;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ leenaars ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb53f2dd5e02..b036ec2feaec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -579,6 +579,8 @@ in {
 
   phonopy = callPackage ../development/python-modules/phonopy { };
 
+  pikepdf = callPackage ../development/python-modules/pikepdf { };
+
   pims = callPackage ../development/python-modules/pims { };
 
   plantuml = callPackage ../tools/misc/plantuml { };
