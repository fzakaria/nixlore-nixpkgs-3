From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.almost: init at 0.1.5
Date: Sun, 28 Oct 2018 13:18:10 +0000
Message-ID: <49341.patch.cb6e5540a47d@nixpkgs.nixlore.dev>
In-Reply-To: <49341@nixpkgs.nixlore.dev>
References: <49341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49341/commits/cb6e5540a47df986dad80445455437fd3240fbce
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/almost/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/almost/default.nix

diff --git a/pkgs/development/python-modules/almost/default.nix b/pkgs/development/python-modules/almost/default.nix
new file mode 100644
index 000000000000..5f6c6936349a
--- /dev/null
+++ b/pkgs/development/python-modules/almost/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pytest, distribute }:
+
+buildPythonPackage rec {
+  pname = "almost";
+  version = "0.1.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0nqgasnmjnjkg0vbdr8nlw1zgbhihnam5yqv01njgc3qn2gsz4p1";
+  };
+
+  buildInputs = [
+    distribute
+  ];
+
+  # Can't find file in own directory?
+  doCheck = false;
+
+  checkInputs = [
+    pytest
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A helper to compare two numbers generously";
+    homepage = "https://github.com/sublee/almost";
+    license = [
+      licenses.bsd
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93aee66a567e..0eac728fc19d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -714,6 +714,10 @@ in {
 
   alembic = callPackage ../development/python-modules/alembic {};
 
+  almost = callPackage ../development/python-modules/almost {
+    inherit (self) pytest distribute;
+  };
+
   allpairspy = callPackage ../development/python-modules/allpairspy { };
 
   ansicolors = callPackage ../development/python-modules/ansicolors {};
