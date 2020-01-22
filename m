From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.doxypypy: init at 0.8.8.6
Date: Wed, 22 Jan 2020 08:02:33 +0000
Message-ID: <78251.patch.81fef9b0f193@nixpkgs.nixlore.dev>
In-Reply-To: <78251@nixpkgs.nixlore.dev>
References: <78251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78251/commits/81fef9b0f19338d531d7f9f999a1ffcc5eef98e9
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doxypypy/default.nix        | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/doxypypy/default.nix

diff --git a/pkgs/development/python-modules/doxypypy/default.nix b/pkgs/development/python-modules/doxypypy/default.nix
new file mode 100644
index 000000000000..af0222633698
--- /dev/null
+++ b/pkgs/development/python-modules/doxypypy/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi}:
+
+buildPythonPackage rec {
+  pname = "doxypypy";
+  version = "0.8.8.6";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "627571455c537eb91d6998d95b32efc3c53562b2dbadafcb17e49593e0dae01b";
+  };
+    
+  meta = with lib; {
+    description = "Doxygen filter for Python";
+    homepage = "https://github.com/Feneric/doxypypy";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a93212d0c1f..d358930e1855 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -608,6 +608,8 @@ in {
     inherit (pkgs) substituteAll dotnet-sdk;
   };
 
+  doxypypy = callPackage ../development/python-modules/doxypypy { };
+
   emcee = callPackage ../development/python-modules/emcee { };
 
   emailthreads = callPackage ../development/python-modules/emailthreads { };
