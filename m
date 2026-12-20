From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.pyside6-essentials: init
Date: Sun, 20 Dec 2026 16:56:46 +0000
Message-ID: <605121.patch.89c8ff50166e@nixpkgs.nixlore.dev>
In-Reply-To: <605121@nixpkgs.nixlore.dev>
References: <605121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605121/commits/89c8ff50166ec15ba9e87850dd339dda359e063c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyside6-essentials/default.nix | 15 +++++++++++++++
 pkgs/top-level/python-packages.nix                |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyside6-essentials/default.nix

diff --git a/pkgs/development/python-modules/pyside6-essentials/default.nix b/pkgs/development/python-modules/pyside6-essentials/default.nix
new file mode 100644
index 000000000000..34068b74d72b
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6-essentials/default.nix
@@ -0,0 +1,15 @@
+{
+  mkPythonMetaPackage,
+  pyside6,
+}:
+
+mkPythonMetaPackage {
+  pname = "pyside6-essentials";
+  inherit (pyside6) version;
+  dependencies = [ pyside6 ];
+  meta = {
+    description = "Python bindings for Qt (essentials meta package)";
+    inherit (pyside6.meta) homepage changelog license platforms;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf4bbc65b3..3d24da853953 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16652,6 +16652,8 @@ self: super: with self; {
     callPackage ../development/python-modules/pyside6 { inherit (pkgs) cmake ninja; }
   );
 
+  pyside6-essentials = callPackage ../development/python-modules/pyside6-essentials { };
+
   pyside6-qtads = callPackage ../development/python-modules/pyside6-qtads { };
 
   pysigma = callPackage ../development/python-modules/pysigma { };
