From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mpld3: init at 0.3
Date: Sat, 05 Oct 2019 12:31:02 +0000
Message-ID: <70457.patch.101d5c1290d8@nixpkgs.nixlore.dev>
In-Reply-To: <70457@nixpkgs.nixlore.dev>
References: <70457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70457/commits/101d5c1290d82cb35969ad58a7fb230485cb4c25
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpld3/default.nix          | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/mpld3/default.nix

diff --git a/pkgs/development/python-modules/mpld3/default.nix b/pkgs/development/python-modules/mpld3/default.nix
new file mode 100644
index 000000000000..9cf0a9146c82
--- /dev/null
+++ b/pkgs/development/python-modules/mpld3/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchPypi, python, buildPythonPackage
+, matplotlib, jinja2
+}:
+
+buildPythonPackage rec {
+  version = "0.3";
+  pname = "mpld3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4d455884a211bf99b37ecc760759435c7bb6a5955de47d8daf4967e301878ab7";
+  };
+
+  propagatedBuildInputs = [ matplotlib jinja2 ];
+  # Tests disabled as they need a working X display
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "D3 Viewer for Matplotlib";
+    homepage = "http://mpld3.github.io";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ unode ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75f2afab0d7e..71fcef16b864 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3784,6 +3784,8 @@ in {
 
   mozterm = callPackage ../development/python-modules/mozterm { };
 
+  mpld3 = callPackage ../development/python-modules/mpld3 { };
+
   mplleaflet = callPackage ../development/python-modules/mplleaflet { };
 
   multidict = callPackage ../development/python-modules/multidict { };
