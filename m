From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nbconflux: init at 0.7.0
Date: Tue, 28 Jan 2020 09:43:45 +0000
Message-ID: <78678.patch.e321a263f631@nixpkgs.nixlore.dev>
In-Reply-To: <78678@nixpkgs.nixlore.dev>
References: <78678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78678/commits/e321a263f631554582993051b141607b3c09d0a4
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nbconflux/default.nix      | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/nbconflux/default.nix

diff --git a/pkgs/development/python-modules/nbconflux/default.nix b/pkgs/development/python-modules/nbconflux/default.nix
new file mode 100644
index 000000000000..c63fcea39ee3
--- /dev/null
+++ b/pkgs/development/python-modules/nbconflux/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, nbconvert, requests }:
+
+buildPythonPackage rec {
+  pname = "nbconflux";
+  version = "0.7.0";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "558e1ec23be44b4ea8fd383094dd89b0b023051cedb6e12889cc590f00bd1fa8";
+  };
+    
+  propagatedBuildInputs = [ nbconvert requests ];
+  
+  meta = with lib; {
+    description = "Converts Jupyter Notebooks to Atlassian Confluence (R) pages using nbconvert";
+    homepage = "https://github.com/Valassis-Digital-Media/nbconflux";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..a758ee55330b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4303,6 +4303,8 @@ in {
 
   names = callPackage ../development/python-modules/names { };
 
+  nbconflux = callPackage ../development/python-modules/nbconflux { };
+
   nbconvert = callPackage ../development/python-modules/nbconvert { };
 
   nbformat = callPackage ../development/python-modules/nbformat { };
