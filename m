From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.macfsevents: init at 0.8.1
Date: Sun, 11 Mar 2018 19:55:19 +0000
Message-ID: <36825.patch.cd48510b4bb0@nixpkgs.nixlore.dev>
In-Reply-To: <36825@nixpkgs.nixlore.dev>
References: <36825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36825/commits/cd48510b4bb0c463155eecab4d22b8e58ab1cf77
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/macfsevents/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/macfsevents/default.nix

diff --git a/pkgs/development/python-modules/macfsevents/default.nix b/pkgs/development/python-modules/macfsevents/default.nix
new file mode 100644
index 000000000000..656a17beb86d
--- /dev/null
+++ b/pkgs/development/python-modules/macfsevents/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, darwin }:
+
+buildPythonPackage rec {
+  pname = "MacFSEvents";
+  version = "0.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "041yhfgl82p68q9fsixh8b6jl1ns7bvq8zd85dkdwlb06mmvc90k";
+  };
+  buildInputs = with darwin.apple_sdk.frameworks; [
+    darwin.cf-private
+    CoreServices
+  ];
+
+  meta = {
+    description = "A python interface to file system observation primitives in Mac OS X";
+    homepage = https://github.com/malthe/macfsevents;
+    license = stdenv.lib.licenses.bsd2;
+    maintainers = with stdenv.lib.maintainers; [ knedlsepp ];
+    platforms = stdenv.lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa7417663159..ec82b8715392 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9519,6 +9519,8 @@ in {
 
   python_magic = callPackage ../development/python-modules/python-magic { };
 
+  macfsevents = callPackage ../development/python-modules/macfsevents { };
+
   magic = buildPythonPackage rec {
     name = "${pkgs.file.name}";
 
