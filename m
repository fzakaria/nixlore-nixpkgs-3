From: "Jens-Rene Giesen" <me@jerengie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.crytic-compile: init at 0.1.6
Date: Wed, 11 Mar 2020 21:54:57 +0000
Message-ID: <82346.patch.b4ffba975cb6@nixpkgs.nixlore.dev>
In-Reply-To: <82346@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346/commits/b4ffba975cb62225031d8a2425248292e334eca8
X-GitHub-Login: jerengie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crytic-compile/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/crytic-compile/default.nix

diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
new file mode 100644
index 000000000000..0e05b8e8f86f
--- /dev/null
+++ b/pkgs/development/python-modules/crytic-compile/default.nix
@@ -0,0 +1,39 @@
+{ lib, buildPythonPackage, fetchPypi, makeWrapper, pythonOlder
+, setuptools
+, pysha3
+, solc
+}:
+
+buildPythonPackage rec {
+  pname = "crytic-compile";
+  version = "0.1.6";
+
+  disabled = pythonOlder "3.6";
+
+  # No Python tests
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "32c30a9c4e6d2122fe01b21648127bca949c43402ed5a91c10bf3aa34a53731a";
+  };
+  
+  nativeBuildInputs = [ makeWrapper ];
+  propagatedBuildInputs = [ pysha3 setuptools ];
+
+  postFixup = ''
+    wrapProgram $out/bin/crytic-compile \
+      --prefix PATH : "${lib.makeBinPath [ solc ]}"
+  '';
+
+  meta = with lib; {
+    description = "Abstraction layer for smart contract build systems";
+    longDescription = ''
+      Crytic-compile is a library to help smart contract compilation.
+      It is used in many Crytic tools, e.g. Slither.
+    '';
+    homepage = "https://github.com/crytic/crytic-compile";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ jerengie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 444b02e5513e..e6b15d115bb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1552,6 +1552,8 @@ in
 
   crudini = callPackage ../tools/misc/crudini { };
 
+  crytic-compile = with python3Packages; toPythonApplication crytic-compile;
+
   csv2odf = callPackage ../applications/office/csv2odf { };
 
   csvkit = callPackage ../tools/text/csvkit { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7197787aafc9..9aa608e3caa4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -573,6 +573,8 @@ in {
 
   crc32c = callPackage ../development/python-modules/crc32c { };
 
+  crytic-compile = callPackage ../development/python-modules/crytic-compile { };
+
   curio = callPackage ../development/python-modules/curio { };
 
   dendropy = callPackage ../development/python-modules/dendropy { };
