From: "Michael Raitza" <spacefrogg-github@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mkdocs-exclude: Init at 1.0.1
Date: Sat, 09 Feb 2019 18:24:12 +0000
Message-ID: <55487.patch.af48af4e201e@nixpkgs.nixlore.dev>
In-Reply-To: <55487@nixpkgs.nixlore.dev>
References: <55487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55487/commits/af48af4e201e2294455ccf903cb29462a06fae8b
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-exclude/default.nix | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-exclude/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
new file mode 100644
index 000000000000..05f8b39998ab
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-exclude/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, setuptools, mkdocs }:
+
+buildPythonPackage rec {
+  pname = "mkdocs-exclude";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "12bjkgmhrd2c7hjszrvw6yp0p4b8y7sb3cadg23p0g60p598xpxp";
+  };
+  nativeBuildInputs = [ setuptools ];
+  propagatedBuildInputs = [ mkdocs ];
+
+  meta = with lib; {
+    description = "A plugin for mkdocs to exclude arbitrary paths and files";
+    homepage = https://github.com/apenwarr/mkdocs-exclude;
+    license = licenses.asl20;
+    maintainers = [ maintainers.spacefrogg ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be51e0673e4c..c7bac44bfb50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -490,6 +490,8 @@ in {
 
   matchpy = callPackage ../development/python-modules/matchpy { };
 
+  mkdocs-exclude = callPackage ../development/python-modules/mkdocs-exclude { };
+
   monty = callPackage ../development/python-modules/monty { };
 
   mininet-python = (toPythonModule (pkgs.mininet.override{ inherit python; })).py;
