From: "Adam Washington" <adam.washington@stfc.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pythonPackages.unittest-xml-reporting: init at 2.1.1
Date: Mon, 12 Mar 2018 09:28:31 +0000
Message-ID: <36852.patch.db2e6b6e9a98@nixpkgs.nixlore.dev>
In-Reply-To: <36852@nixpkgs.nixlore.dev>
References: <36852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36852/commits/db2e6b6e9a98b7432e29d57dbd3340124a0dc9bd
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is used by Sasview, which will be added in a later commit.
---
 pkgs/top-level/python-packages.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc525cb1c9f8..298c8145b0ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17349,6 +17349,29 @@ in {
     };
   };
 
+  unittest-xml-reporting = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "unittest-xml-reporting";
+    version = "2.1.1";
+
+    propagatedBuildInputs = with self; [six];
+
+    # The tarball from Pypi doesn't actually contain the unit tests
+    doCheck = false;
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1jwkqx5gfphkymp3xwqvlb94ng22gpbqh36vbbnsrpk1a0mammm6";
+    };
+    meta = with stdenv.lib; {
+      homepage = https://github.com/xmlrunner/unittest-xml-reporting/tree/master/;
+      description = "A unittest runner that can save test results to XML files";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ rprospero ];
+    };
+  };
+
+
   uritemplate_py = buildPythonPackage rec {
     name = "uritemplate.py-${version}";
     version = "0.3.0";
