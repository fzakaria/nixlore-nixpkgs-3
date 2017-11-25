From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.ruffus: init at 2.6.3
Date: Sat, 25 Nov 2017 23:51:32 +0000
Message-ID: <32053.patch.bf27fbcbfb54@nixpkgs.nixlore.dev>
In-Reply-To: <32053@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053/commits/bf27fbcbfb541480f0ecf1614199fcf54cb27889
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruffus/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruffus/default.nix

diff --git a/pkgs/development/python-modules/ruffus/default.nix b/pkgs/development/python-modules/ruffus/default.nix
new file mode 100644
index 000000000000..c56d19db49e9
--- /dev/null
+++ b/pkgs/development/python-modules/ruffus/default.nix
@@ -0,0 +1,24 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  isPyPy,
+}:
+
+buildPythonPackage rec {
+  pname = "ruffus";
+  version = "2.6.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0qah7rzf9p1l8sj0z19lfyb9dqdwv9a9b4sybv8r2g810bc2i1yp";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = http://www.ruffus.org.uk/;
+    description = "A Computation Pipeline library for python.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hyper_ch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90d8c177b1e7..ede4e81c82f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16955,6 +16955,8 @@ in {
     };
   };
 
+  ruffus = callPackage ../development/python-modules/ruffus { };
+
   qscintilla = disabledIf (isPy3k || isPyPy)
     (buildPythonPackage rec {
       # TODO: Qt5 support
