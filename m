From: "Lucio Delelis" <ldelelis@est.frba.utn.edu.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python.pkgs.itypes: init at 1.1.0
Date: Fri, 23 Aug 2019 02:40:27 +0000
Message-ID: <67319.patch.e42c7ae0fcac@nixpkgs.nixlore.dev>
In-Reply-To: <67319@nixpkgs.nixlore.dev>
References: <67319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67319/commits/e42c7ae0fcac0e7c3e54eea500189fe643b4c501
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/itypes/default.nix         | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/itypes/default.nix

diff --git a/pkgs/development/python-modules/itypes/default.nix b/pkgs/development/python-modules/itypes/default.nix
new file mode 100644
index 000000000000..1a9bad5c9285
--- /dev/null
+++ b/pkgs/development/python-modules/itypes/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  pname = "itypes";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c6e77bb9fd68a4bfeb9d958fea421802282451a25bac4913ec94db82a899c073";
+  };
+
+  # Pypi does not provide test files
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Basic immutable container types for Python.";
+    license = licenses.bsd3;
+    homepage = "https://github.com/tomchristie/itypes";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2067305b53e6..2e461a1d6dad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -673,6 +673,8 @@ in {
 
   inquirer = callPackage ../development/python-modules/inquirer { };
 
+  itypes = callPackage ../development/python-modules/itypes { };
+
   jira = callPackage ../development/python-modules/jira { };
 
   jwcrypto = callPackage ../development/python-modules/jwcrypto { };
