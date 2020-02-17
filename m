From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.scs-python: init at 2.1.1-2
Date: Mon, 17 Feb 2020 09:00:56 +0000
Message-ID: <80342.patch.347e1077da72@nixpkgs.nixlore.dev>
In-Reply-To: <80342@nixpkgs.nixlore.dev>
References: <80342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80342/commits/347e1077da72155854c9c1ec7f282e6fb5e61b9c
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scs-python/default.nix     | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100755 pkgs/development/python-modules/scs-python/default.nix

diff --git a/pkgs/development/python-modules/scs-python/default.nix b/pkgs/development/python-modules/scs-python/default.nix
new file mode 100755
index 000000000000..a3aabfa74673
--- /dev/null
+++ b/pkgs/development/python-modules/scs-python/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, nose, numpy, scipy }:
+
+buildPythonPackage rec {
+  pname = "scs";
+  version = "2.1.1-2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f816cfe3d4b4cff3ac2b8b96588c5960ddd2a3dc946bda6b09db04e7bc6577f2";
+  };
+
+  propagatedBuildInputs = [ numpy scipy ];
+  
+  checkInputs = [ nose ];
+  
+  checkPhase = ''
+    nosetests test
+  '';
+  
+  meta = with lib; {
+    description = "Interface for Splitting Conic Solver";
+    homepage = "https://github.com/bodono/scs-python";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4b2efb3ae9b..90195c6a48a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5376,6 +5376,8 @@ in {
 
   scp = callPackage ../development/python-modules/scp {};
 
+  scs-python = callPackage ../development/python-modules/scs-python { };
+
   seaborn = callPackage ../development/python-modules/seaborn { };
 
   seabreeze = callPackage ../development/python-modules/seabreeze { };
