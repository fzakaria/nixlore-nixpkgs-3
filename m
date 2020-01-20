From: "Rakesh Gupta" <rakeshgupta4u@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added pyproj 1.9.6
Date: Mon, 20 Jan 2020 10:58:43 +0000
Message-ID: <78092.patch.084a7134e6b1@nixpkgs.nixlore.dev>
In-Reply-To: <78092@nixpkgs.nixlore.dev>
References: <78092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78092/commits/084a7134e6b1a04353cd3d83dcfcc2b218e1aa27
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyproj/1.9.6.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyproj/1.9.6.nix

diff --git a/pkgs/development/python-modules/pyproj/1.9.6.nix b/pkgs/development/python-modules/pyproj/1.9.6.nix
new file mode 100644
index 000000000000..c4eb55bb1db0
--- /dev/null
+++ b/pkgs/development/python-modules/pyproj/1.9.6.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, nose2
+, cython
+, proj ? null
+}:
+
+buildPythonPackage (rec {
+  pname = "pyproj";
+  version = "1.9.6";
+
+  src = fetchFromGitHub {
+    owner = "pyproj4";
+    repo = "pyproj";
+    rev = "v${version}rel";
+    sha256 = "sha256:18v4h7jx4mcc0x2xy8y7dfjq9bzsyxs8hdb6v67cabvlz2njziqy";
+  };
+
+  buildInputs = [ cython ];
+
+  checkInputs = [ nose2 ];
+
+  checkPhase = ''
+    runHook preCheck
+    pushd unittest  # changing directory should ensure we're importing the global pyproj
+    ${python.interpreter} test.py && ${python.interpreter} -c "import doctest, pyproj, sys; sys.exit(doctest.testmod(pyproj)[0])"
+    popd
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Python interface to PROJ.4 library";
+    homepage = https://github.com/pyproj4/pyproj;
+    license = with lib.licenses; [ isc ];
+  };
+} // (if proj == null then {} else { PROJ_DIR = proj; }))
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1e854b007ed..89070a651a12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4851,6 +4851,8 @@ in {
 
   pyproj = callPackage ../development/python-modules/pyproj { };
 
+  pyproj1 = callPackage ../development/python-modules/pyproj/1.9.6.nix { proj = null;};
+
   pyqrcode = callPackage ../development/python-modules/pyqrcode { };
 
   pyrabbit2 = callPackage ../development/python-modules/pyrabbit2 { };
