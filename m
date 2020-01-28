From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pipdeptree: init at 0.13.2
Date: Tue, 28 Jan 2020 09:45:10 +0000
Message-ID: <78681.patch.243f3d54d315@nixpkgs.nixlore.dev>
In-Reply-To: <78681@nixpkgs.nixlore.dev>
References: <78681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78681/commits/243f3d54d315262cc8f53eeb9194dc2d9b2092db
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pipdeptree/default.nix     | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pipdeptree/default.nix

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
new file mode 100644
index 000000000000..de77dc02a674
--- /dev/null
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, pip, setuptools }:
+
+buildPythonPackage rec {
+  pname = "pipdeptree";
+  version = "0.13.2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f54a2388cfe3cbaa08f4702ee8957f0f3f0d6ff65899833ea57f12f2fc4ae0c1";
+  };
+  
+  propagatedBuildInputs = [ pip setuptools ];
+  
+  meta = with lib; {
+    description = "Command line utility to show dependency tree of packages";
+    homepage = "https://github.com/naiquevin/pipdeptree";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..56b550a0d8f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4656,6 +4656,8 @@ in {
 
   pipdate = callPackage ../development/python-modules/pipdate { };
 
+  pipdeptree = callPackage ../development/python-modules/pipdeptree { };
+
   pika = callPackage ../development/python-modules/pika { };
 
   pika-pool = callPackage ../development/python-modules/pika-pool { };
