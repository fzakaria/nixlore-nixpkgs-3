From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.redo: init at 2.0.3
Date: Tue, 28 Jan 2020 09:52:55 +0000
Message-ID: <78686.patch.c3056f9e8edf@nixpkgs.nixlore.dev>
In-Reply-To: <78686@nixpkgs.nixlore.dev>
References: <78686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78686/commits/c3056f9e8edfd1bd4d1dc8f72c034a4e24b56c72
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/redo/default.nix            | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/redo/default.nix

diff --git a/pkgs/development/python-modules/redo/default.nix b/pkgs/development/python-modules/redo/default.nix
new file mode 100644
index 000000000000..67d34af09454
--- /dev/null
+++ b/pkgs/development/python-modules/redo/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi}:
+
+buildPythonPackage rec {
+  pname = "redo";
+  version = "2.0.3";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "71161cb0e928d824092a5f16203939bbc0867ce4c4685db263cf22c3ae7634a8";
+  };
+    
+  meta = with lib; {
+    description = "Utilities to retry Python callables";
+    homepage = "https://github.com/bhearsum/redo";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..2579f3b53048 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1314,6 +1314,8 @@ in {
 
   pyvoro = callPackage ../development/python-modules/pyvoro { };
 
+  redo = callPackage ../development/python-modules/redo { };
+  
   relatorio = callPackage ../development/python-modules/relatorio { };
 
   reproject = callPackage ../development/python-modules/reproject { };
