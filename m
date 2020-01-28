From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.spavro: init at 1.1.22
Date: Tue, 28 Jan 2020 09:54:07 +0000
Message-ID: <78688.patch.f2366f448e04@nixpkgs.nixlore.dev>
In-Reply-To: <78688@nixpkgs.nixlore.dev>
References: <78688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78688/commits/f2366f448e04cc4c6ea8beae23b7686a912c7d84
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spavro/default.nix         | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/spavro/default.nix

diff --git a/pkgs/development/python-modules/spavro/default.nix b/pkgs/development/python-modules/spavro/default.nix
new file mode 100644
index 000000000000..25591ad8b583
--- /dev/null
+++ b/pkgs/development/python-modules/spavro/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, six }:
+
+buildPythonPackage rec {
+  pname = "spavro";
+  version = "1.1.22";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "14f3643cb17dfa5550dc20e114c56c92c31408c050726f5429ccbcedda60fc79";
+  };
+  
+  propagatedBuildInputs = [ six ];
+  
+  meta = with lib; {
+    description = "(SP)eedier AVRO implementation using Cython";
+    homepage = "http://github.com/pluralsight/spavro";
+    license = licenses.asl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..ff78ddb09856 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1394,6 +1394,8 @@ in {
 
   sparse = callPackage ../development/python-modules/sparse { };
 
+  spavro =  callPackage ../development/python-modules/spavro { };
+
   spglib = callPackage ../development/python-modules/spglib { };
 
   sshpubkeys = callPackage ../development/python-modules/sshpubkeys { };
