From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amazonGlacierCmdInterface: add expression
Date: Wed, 11 Feb 2015 02:44:50 +0000
Message-ID: <6295.patch.ad6d182e87ba@nixpkgs.nixlore.dev>
In-Reply-To: <6295@nixpkgs.nixlore.dev>
References: <6295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6295/commits/ad6d182e87ba0d918c1eb41b974c9a44386cbeb5
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../amazon-glacier-cmd-interface/default.nix  | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix

diff --git a/pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix b/pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix
new file mode 100644
index 000000000000..4474392a984b
--- /dev/null
+++ b/pkgs/tools/backup/amazon-glacier-cmd-interface/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, buildPythonPackage, pythonPackages }:
+
+buildPythonPackage rec {
+  name    = "amazon-glacier-cmd-interface-${version}";
+  version = "2014-01-30";
+
+  src = fetchFromGitHub {
+    owner  = "uskudnik";
+    repo   = "amazon-glacier-cmd-interface";
+    rev    = "cd642612c5870c4cb0d2232863e8dd75e3b1d399";
+    sha256 = "1h2cbcc81gyqdzvdf1616gk3lzy3bzqfr06h1zb4pqqbnxixyh0r";
+  };
+
+  meta = {
+    description = "Command line interface for Amazon Glacier";
+    homepage    = https://github.com/uskudnik/amazon-glacier-cmd-interface;
+    license     = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.lovek323 ];
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    argparse
+    boto
+    dateutil
+    prettytable
+    pytz
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a66fdcef1aa..d4392db9e6d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -491,6 +491,8 @@ let
 
   airfield = callPackage ../tools/networking/airfield { };
 
+  amazonGlacierCmdInterface = callPackage ../tools/backup/amazon-glacier-cmd-interface { };
+
   analog = callPackage ../tools/admin/analog {};
 
   apktool = callPackage ../development/tools/apktool {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4259e7d49313..e426ec9c7b70 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -62,6 +62,8 @@ let
 
   # packages defined elsewhere
 
+  amazonGlacierCmdInterface = callPackage ../tools/backup/amazon-glacier-cmd-interface { };
+
   blivet = callPackage ../development/python-modules/blivet { };
 
   dbus = callPackage ../development/python-modules/dbus {
