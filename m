From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.data_hacks: init at 0.3.1
Date: Wed, 22 Jan 2020 15:22:24 +0000
Message-ID: <78298.patch.b198a2ebf52e@nixpkgs.nixlore.dev>
In-Reply-To: <78298@nixpkgs.nixlore.dev>
References: <78298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78298/commits/b198a2ebf52ef7f08eaf5fe665926774c5aa8ce8
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/data_hacks/default.nix      | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/data_hacks/default.nix

diff --git a/pkgs/development/python-modules/data_hacks/default.nix b/pkgs/development/python-modules/data_hacks/default.nix
new file mode 100644
index 000000000000..c17971d90a7d
--- /dev/null
+++ b/pkgs/development/python-modules/data_hacks/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi}:
+
+buildPythonPackage rec {
+  pname = "data_hacks";
+  version = "0.3.1";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "aa047cec15f6577ef2e1d1c0de45e4fe160da0ce92c8d956636fd35c8d6efc15";
+  };
+    
+  meta = with lib; {
+    description = "Command line utilities for data analysis";
+    homepage = "https://github.com/bitly/data_hacks";
+    license = licenses.unlicense;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..05aa4aa32a42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -584,6 +584,8 @@ in {
 
   datashader = callPackage ../development/python-modules/datashader { };
 
+  data_hacks = callPackage ../development/python-modules/data_hacks { };
+
   dbf = callPackage ../development/python-modules/dbf { };
 
   dbfread = callPackage ../development/python-modules/dbfread { };
