From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pythonPackages.pyface: init at 5.1.0
Date: Tue, 25 Oct 2016 11:59:33 +0000
Message-ID: <19853.patch.f92721e25c45@nixpkgs.nixlore.dev>
In-Reply-To: <19853@nixpkgs.nixlore.dev>
References: <19853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19853/commits/f92721e25c45db6a0e314c5f2e0b6480f6d4030e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyface/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyface/default.nix

diff --git a/pkgs/development/python-modules/pyface/default.nix b/pkgs/development/python-modules/pyface/default.nix
new file mode 100644
index 000000000000..625d560cddd4
--- /dev/null
+++ b/pkgs/development/python-modules/pyface/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pygments
+, traits
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "pyface";
+  name = "pyface-${version}";
+  version = "5.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d5951f51887e776d5b0ae0ce240c12ad350fe76af63ee96b7a07dda688ba68c4";
+  };
+
+  checkInputs = [ nose ];
+  propagatedBuildInputs = [ pygments traits ];
+
+  # Lot of NotImplementedError
+  doCheck = false;
+  checkPhase = ''
+    nosetests
+  '';
+
+  meta = {
+    description = "Traits-capable windowing framework";
+    homepage = https://docs.enthought.com/pyface;
+    license = lib.licenses.bsd3;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2585f2e6782f..1e50f455698e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18169,6 +18169,8 @@ in {
 
   pyext = callPackage ../development/python-modules/pyext { };
 
+  pyface = callPackage ../development/python-modules/pyface { };
+
   pyfantom = buildPythonPackage rec {
      name = "pyfantom-${version}";
      version = "unstable-2013-12-18";
