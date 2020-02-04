From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.superlance: init at 1.0.0
Date: Tue, 04 Feb 2020 11:36:22 +0000
Message-ID: <79213.patch.f5391b64d7b7@nixpkgs.nixlore.dev>
In-Reply-To: <79213@nixpkgs.nixlore.dev>
References: <79213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79213/commits/f5391b64d7b7df9e94a922c79c467fe6ded3fd74
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/superlance/default.nix     | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/superlance/default.nix

diff --git a/pkgs/development/python-modules/superlance/default.nix b/pkgs/development/python-modules/superlance/default.nix
new file mode 100644
index 000000000000..68830be4cc37
--- /dev/null
+++ b/pkgs/development/python-modules/superlance/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, supervisor }:
+
+buildPythonPackage rec {
+  pname = "superlance";
+  version = "1.0.0";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f697c71341e9a686f3a0ff3f04a82448523eac0a6121484933729ba65a973a63";
+  };
+    
+  propagatedBuildInputs = [ supervisor ];
+  
+  meta = with lib; {
+    description = "Superlance plugins for supervisord";
+    homepage = "https://github.com/Supervisor/superlance";
+    license = licenses.free; # http://www.repoze.org/LICENSE.txt
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..caaca6e74f66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5419,6 +5419,8 @@ in {
 
   supervisor = callPackage ../development/python-modules/supervisor {};
 
+  superlance = callPackage ../development/python-modules/superlance { };
+
   subprocess32 = callPackage ../development/python-modules/subprocess32 { };
 
   spark_parser = callPackage ../development/python-modules/spark_parser { };
