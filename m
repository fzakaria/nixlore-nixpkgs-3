From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pdfrw: init at 0.4
Date: Tue, 28 Jan 2020 09:44:25 +0000
Message-ID: <78679.patch.2a7dbb36c7f5@nixpkgs.nixlore.dev>
In-Reply-To: <78679@nixpkgs.nixlore.dev>
References: <78679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78679/commits/2a7dbb36c7f5cced7849c7f57a3e2fd009c9e2bb
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdfrw/default.nix          | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdfrw/default.nix

diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
new file mode 100644
index 000000000000..0825a66eeefd
--- /dev/null
+++ b/pkgs/development/python-modules/pdfrw/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi}:
+
+buildPythonPackage rec {
+  pname = "pdfrw";
+  version = "0.4";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0dc0494a0e6561b268542b28ede2280387c2728114f117d3bb5d8e4787b93ef4";
+  };
+
+  # Testing depends on external resources, not included in the package
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "PDF file reader/writer library";
+    homepage = "https://github.com/pmaupin/pdfrw";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..01e607f2c724 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4624,6 +4624,8 @@ in {
 
   pdfkit = callPackage ../development/python-modules/pdfkit { };
 
+  pdfrw = callPackage ../development/python-modules/pdfrw { };
+
   periodictable = callPackage ../development/python-modules/periodictable { };
 
   pgcli = callPackage ../development/tools/database/pgcli {};
