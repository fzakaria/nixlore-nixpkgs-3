From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.redo: init at 2.0.3
Date: Wed, 05 Feb 2020 14:47:32 +0000
Message-ID: <79273.patch.b4a98ec5a3e6@nixpkgs.nixlore.dev>
In-Reply-To: <79273@nixpkgs.nixlore.dev>
References: <79273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79273/commits/b4a98ec5a3e6266d1ae15f4cf85dc1c50349dafd
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/redo/default.nix           | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/redo/default.nix

diff --git a/pkgs/development/python-modules/redo/default.nix b/pkgs/development/python-modules/redo/default.nix
new file mode 100644
index 000000000000..ffdc73960353
--- /dev/null
+++ b/pkgs/development/python-modules/redo/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchFromGitHub, mock, pytest }:
+
+buildPythonPackage rec {
+  pname = "redo";
+  version = "2.0.3";
+  
+  src = fetchFromGitHub {
+    owner = "bhearsum";
+    repo = "redo";
+    rev = version;
+    sha256 = "0gkl60dm04mbl9bdvsjz95l8zb6di6zw3i41s1rr7sk8k565rbc2";
+  };
+  
+  checkInputs = [ mock pytest ];
+  
+  meta = with lib; {
+    description = "Utilities to retry Python callables";
+    homepage = "https://github.com/bhearsum/redo";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..5c18bc583622 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1314,6 +1314,8 @@ in {
 
   pyvoro = callPackage ../development/python-modules/pyvoro { };
 
+  redo = callPackage ../development/python-modules/redo { };
+  
   relatorio = callPackage ../development/python-modules/relatorio { };
 
   reproject = callPackage ../development/python-modules/reproject { };
