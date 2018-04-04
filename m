From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] pythonPackages.debian: Move to own file
Date: Wed, 04 Apr 2018 17:54:04 +0000
Message-ID: <38439.patch.adb19caa9dac@nixpkgs.nixlore.dev>
In-Reply-To: <38439@nixpkgs.nixlore.dev>
References: <38439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38439/commits/adb19caa9dacd5f8fb52369165cc8877ac7fa674
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debian/default.nix | 14 ++++++++++++++
 pkgs/top-level/python-packages.nix                 | 11 +----------
 2 files changed, 15 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/debian/default.nix

diff --git a/pkgs/development/python-modules/debian/default.nix b/pkgs/development/python-modules/debian/default.nix
new file mode 100644
index 000000000000..38d81c1f16b5
--- /dev/null
+++ b/pkgs/development/python-modules/debian/default.nix
@@ -0,0 +1,14 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, chardet, six}:
+
+buildPythonPackage rec {
+  pname = "python-debian";
+  version = "0.1.23";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "193faznwnjc3n5991wyzim6h9gyq1zxifmfrnpm3avgkh7ahyynh";
+  };
+
+  propagatedBuildInputs = [ chardet six ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cf28276c23e..ac1066f811ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1195,16 +1195,7 @@ in {
 
   datadog = callPackage ../development/python-modules/datadog {};
 
-  debian = buildPythonPackage rec {
-    name = "${pname}-${version}";
-    pname = "python-debian";
-    version = "0.1.23";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/${pname}/${name}.tar.gz";
-      sha256 = "193faznwnjc3n5991wyzim6h9gyq1zxifmfrnpm3avgkh7ahyynh";
-    };
-    propagatedBuildInputs = with self; [ chardet six ];
-  };
+  debian = callPackage ../development/python-modules/debian {};
 
   defusedxml = buildPythonPackage rec {
     name = "${pname}-${version}";
