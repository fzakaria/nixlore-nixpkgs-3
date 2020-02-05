From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-irodsclient: init at 0.8.2
Date: Wed, 05 Feb 2020 14:50:39 +0000
Message-ID: <79275.patch.68a98baf2dd2@nixpkgs.nixlore.dev>
In-Reply-To: <79275@nixpkgs.nixlore.dev>
References: <79275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79275/commits/68a98baf2dd28a6d46be7291e7850e0b7526c52b
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-irodsclient/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-irodsclient/default.nix

diff --git a/pkgs/development/python-modules/python-irodsclient/default.nix b/pkgs/development/python-modules/python-irodsclient/default.nix
new file mode 100644
index 000000000000..82c018e64edf
--- /dev/null
+++ b/pkgs/development/python-modules/python-irodsclient/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchPypi, prettytable, six }:
+
+buildPythonPackage rec {
+  pname = "python-irodsclient";
+  version = "0.8.2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e77c345bea028c748047656f35f576210528b1332087b5f0a7e2ddd179301447";
+  };
+  
+  # xmlrunner is not necessary
+  patchPhase = ''
+    substituteInPlace setup.py --replace "'xmlrunner>=1.7.7'" ""
+  '';
+  
+  propagatedBuildInputs = [ prettytable six ];
+  
+  # Test depends on existing iRODS installation
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "Python API for iRODS";
+    homepage = "https://github.com/irods/python-irodsclient";
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..6ed780d0de61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6548,6 +6548,8 @@ in {
 
   irc = callPackage ../development/python-modules/irc { };
 
+  python-irodsclient = callPackage ../development/python-modules/python-irodsclient { };
+
   jaraco_logging = callPackage ../development/python-modules/jaraco_logging { };
 
   jaraco_text = callPackage ../development/python-modules/jaraco_text { };
