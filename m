From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] python.pkgs.vcversioner: 2.14.0.0 -> 2.16.0.0
Date: Sun, 27 Aug 2017 16:09:54 +0000
Message-ID: <28615.patch.3c6d0f1d3a2f@nixpkgs.nixlore.dev>
In-Reply-To: <28615@nixpkgs.nixlore.dev>
References: <28615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28615/commits/3c6d0f1d3a2f0042cc521a50d8afc2405784517f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vcversioner/default.nix     | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             | 14 +-------------
 2 files changed, 19 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/vcversioner/default.nix

diff --git a/pkgs/development/python-modules/vcversioner/default.nix b/pkgs/development/python-modules/vcversioner/default.nix
new file mode 100644
index 000000000000..1b9819c035db
--- /dev/null
+++ b/pkgs/development/python-modules/vcversioner/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "vcversioner";
+  version = "2.16.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16z10sm78jd7ca3jbkgc3q5i8a8q7y1h21q1li21yy3rlhbhrrns";
+  };
+
+  meta = with stdenv.lib; {
+    description = "take version numbers from version control";
+    homepage = https://github.com/habnabit/vcversioner;
+    licenses = licenses.isc;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53aac957e51c..e79d7329d802 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9806,19 +9806,7 @@ in {
 
   jsonschema = callPackage ../development/python-modules/jsonschema { };
 
-  vcversioner = buildPythonPackage rec {
-    name = "vcversioner-${version}";
-    version = "2.14.0.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/v/vcversioner/vcversioner-${version}.tar.gz";
-      sha256 = "11ivq1bm7v0yb4nsfbv9m7g7lyjn112gbvpjnjz8nv1fx633dm5c";
-    };
-
-    meta = with stdenv.lib; {
-      homepage = "https://github.com/habnabit/vcversioner";
-    };
-  };
+  vcversioner = callPackage ../development/python-modules/vcversioner { };
 
   falcon = buildPythonPackage (rec {
     name = "falcon-1.0.0";
