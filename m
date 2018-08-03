From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.ReParser: init at 1.4.3
Date: Fri, 03 Aug 2018 21:17:58 +0000
Message-ID: <44425.patch.b497d3342c81@nixpkgs.nixlore.dev>
In-Reply-To: <44425@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425/commits/b497d3342c81b4deaff70a53d86b4b63893c5f4c
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ReParser/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/ReParser/default.nix

diff --git a/pkgs/development/python-modules/ReParser/default.nix b/pkgs/development/python-modules/ReParser/default.nix
new file mode 100644
index 000000000000..f2865bbb19ca
--- /dev/null
+++ b/pkgs/development/python-modules/ReParser/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k}:
+
+buildPythonPackage rec {
+  pname = "ReParser";
+  version = "1.4.3";
+  
+  disabled = ! isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e69caf58a29d6e04723f6a7a456d304b7acfcf413957dafcd90ee49eccc2d15a";
+  };
+
+  # Not tests included in PyPi package;
+  doCheck = false;
+
+  meta = {
+    description = "Simple regex-based lexer/parser for inline markup";
+    license = stdenv.lib.licenses.mit;
+    homepage = https://github.com/xmikos/reparser;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4413b931bad5..eebe4d8175b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2216,7 +2216,7 @@ in {
   });
 
   elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
-
+  
   entrypoints = callPackage ../development/python-modules/entrypoints { };
 
   enzyme = callPackage ../development/python-modules/enzyme {};
@@ -11847,6 +11847,8 @@ in {
 
   readlike = callPackage ../development/python-modules/readlike { };
 
+  ReParser = callPackage ../development/python-modules/ReParser { };
+
   rivet = disabledIf isPy3k (toPythonModule (pkgs.rivet.override {
     python2 = python;
   }));
