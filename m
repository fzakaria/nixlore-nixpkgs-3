From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pythonPackages.intel-openmp: init at 2020.0.133
Date: Fri, 10 May 2019 21:21:48 +0000
Message-ID: <61253.patch.12c781be3ea5@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253/commits/12c781be3ea5ae22f77da8c69e9bee48c5f42aab
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intel-openmp/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/intel-openmp/default.nix

diff --git a/pkgs/development/python-modules/intel-openmp/default.nix b/pkgs/development/python-modules/intel-openmp/default.nix
new file mode 100644
index 000000000000..215e0cc2e020
--- /dev/null
+++ b/pkgs/development/python-modules/intel-openmp/default.nix
@@ -0,0 +1,29 @@
+{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k
+, numpy
+}:
+buildPythonPackage rec {
+  pname = "intel-openmp";
+  version = "2020.0.133";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "intel_openmp";
+    format = "wheel";
+    platform = "manylinux1_x86_64";
+    python = "py2.py3";
+    sha256 = "cb9a12b0a1cb3f9c44a75959f687e548dc642a9470be3c63f73bccf291b8dcc8";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  meta = {
+    homepage = "https://software.intel.com/en-us/articles/empowering-science-with-high-performance-python";
+    description = "Intel OpenMP Runtime Library";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.issl;
+    maintainers = with lib.maintainers; [ tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60d7b5688664..334d95222537 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2354,6 +2354,8 @@ in {
   }));
 
   impacket = callPackage ../development/python-modules/impacket { };
+  
+  intel-openmp = callPackage ../development/python-modules/intel-openmp { };
 
   jsonlines = callPackage ../development/python-modules/jsonlines { };
 
