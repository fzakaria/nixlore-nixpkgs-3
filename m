From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.supervisor-checks: init at 0.8.1
Date: Tue, 28 Jan 2020 09:56:15 +0000
Message-ID: <78692.patch.2c541094b7c6@nixpkgs.nixlore.dev>
In-Reply-To: <78692@nixpkgs.nixlore.dev>
References: <78692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78692/commits/2c541094b7c6cd72147573fea64bfac706c44a0a
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../supervisor-checks/default.nix             | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/supervisor-checks/default.nix

diff --git a/pkgs/development/python-modules/supervisor-checks/default.nix b/pkgs/development/python-modules/supervisor-checks/default.nix
new file mode 100644
index 000000000000..abe1f2a7deee
--- /dev/null
+++ b/pkgs/development/python-modules/supervisor-checks/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, psutil, nose }:
+
+buildPythonPackage rec {
+  pname = "supervisor_checks";
+  version = "0.8.1";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1474150aed0acdea726cc9ffdf6b728e2ed8aa8ef89d8d979cd2fb8f4444d987";
+  };
+  
+  propagatedBuildInputs = [ psutil ];
+  
+  checkInputs = [ nose ];
+  
+  meta = with lib; {
+    description = "Health-check framework for Supervisor-based services";
+    homepage = "https://github.com/vovanec/supervisor_checks";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..333d53a335dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5419,6 +5419,8 @@ in {
 
   supervisor = callPackage ../development/python-modules/supervisor {};
 
+  supervisor-checks = callPackage ../development/python-modules/supervisor-checks {};
+
   subprocess32 = callPackage ../development/python-modules/subprocess32 { };
 
   spark_parser = callPackage ../development/python-modules/spark_parser { };
