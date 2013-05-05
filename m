From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spyder: new package
Date: Sun, 05 May 2013 11:18:48 +0000
Message-ID: <502.patch.8095d76a7388@nixpkgs.nixlore.dev>
In-Reply-To: <502@nixpkgs.nixlore.dev>
References: <502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502/commits/8095d76a73881bf83d81c21efe4ec0ed4c2efe42
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spyder (previously known as Pydee) is a powerful interactive development
environment for the Python language with advanced editing, interactive
testing, debugging and introspection features.

The name Spyder comes from Scientific PYthon Development EnviRonment.
---
 pkgs/applications/science/spyder/default.nix | 28 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/science/spyder/default.nix

diff --git a/pkgs/applications/science/spyder/default.nix b/pkgs/applications/science/spyder/default.nix
new file mode 100644
index 000000000000..772a25ed4a1a
--- /dev/null
+++ b/pkgs/applications/science/spyder/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, buildPythonPackage, unzip, sphinx, pyside }:
+
+buildPythonPackage rec {
+  name = "spyder-2.1.13.1";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "https://spyderlib.googlecode.com/files/${name}.zip";
+    sha256 = "1sg88shvw6k2v5428k13mah4pyqng43856rzr6ypz5qgwn0677ya";
+  };
+
+  buildInputs = [ unzip sphinx ];
+  propagatedBuildInputs = [ pyside ];
+
+  # There is no test for spyder
+  doCheck = false;
+
+  meta = {
+    description = "Scientific PYthon Development EnviRonment (SPYDER)";
+    longDescription = ''
+      Spyder (previously known as Pydee) is a powerful interactive development
+      environment for the Python language with advanced editing, interactive
+      testing, debugging and introspection features.
+    '';
+    homepage = https://code.google.com/p/spyderlib/;
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f8ceb043523..77af5f6eca36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8716,6 +8716,10 @@ let
 
   gravit = callPackage ../applications/science/astronomy/gravit { };
 
+  spyder = callPackage ../applications/science/spyder {
+    inherit (pythonPackages) sphinx;
+  };
+
   stellarium = callPackage ../applications/science/astronomy/stellarium { };
 
   ### SCIENCE/GEOMETRY
