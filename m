From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pythonPackages.pygmsh: init at 5.0.2
Date: Thu, 11 Jul 2019 22:00:10 +0000
Message-ID: <64643.patch.bb9bf71c973a@nixpkgs.nixlore.dev>
In-Reply-To: <64643@nixpkgs.nixlore.dev>
References: <64643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64643/commits/bb9bf71c973ac12441dc03c199fb5b288046a046
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygmsh/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygmsh/default.nix

diff --git a/pkgs/development/python-modules/pygmsh/default.nix b/pkgs/development/python-modules/pygmsh/default.nix
new file mode 100644
index 000000000000..2afa99ae4570
--- /dev/null
+++ b/pkgs/development/python-modules/pygmsh/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, meshio
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "pygmsh";
+  version = "5.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0fbd1579aa1a9dbe70ae4aec9d2674d36eb2f9bb18b2a4f71d455107c708fcef";
+  };
+
+  propagatedBuildInputs = [
+    meshio
+    numpy
+  ];
+
+  meta = with lib; {
+    description = "Python frontend for Gmsh";
+    homepage = https://github.com/nschloe/pygmsh;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96e391a54087..24f34e8be68a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -722,6 +722,8 @@ in {
 
   pygmo = callPackage ../development/python-modules/pygmo { };
 
+  pygmsh = callPackage ../development/python-modules/pygmsh { };
+
   pygobject2 = callPackage ../development/python-modules/pygobject {
     inherit (pkgs) pkgconfig;
   };
