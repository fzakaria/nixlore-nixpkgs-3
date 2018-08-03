From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.readlike: init at 0.1.2
Date: Fri, 03 Aug 2018 21:17:57 +0000
Message-ID: <44425.patch.d0f94db87270@nixpkgs.nixlore.dev>
In-Reply-To: <44425@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425/commits/d0f94db872706289d19fb937c1d298ead4f0bf98
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/readlike/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/readlike/default.nix

diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
new file mode 100644
index 000000000000..52a48ef442fc
--- /dev/null
+++ b/pkgs/development/python-modules/readlike/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi, python }:
+
+buildPythonPackage rec {
+  pname = "readlike";
+  version = "0.1.2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08645493a24eecbcad70a5ed7fbf1a3820ba5e57e9690297edc485c2992f66b2";
+  };
+
+  # no tests included in PyPi package
+  doCheck = false;
+
+  meta = {
+    description = "GNU Readline-like line editing module";
+    license = stdenv.lib.licenses.mit;
+    homepage = https://github.com/jangler/readlike;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6fc3a140eb81..4413b931bad5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11845,6 +11845,8 @@ in {
 
   readme_renderer = callPackage ../development/python-modules/readme_renderer { };
 
+  readlike = callPackage ../development/python-modules/readlike { };
+
   rivet = disabledIf isPy3k (toPythonModule (pkgs.rivet.override {
     python2 = python;
   }));
