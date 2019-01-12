From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.glances: add graph support
Date: Sat, 12 Jan 2019 14:48:53 +0000
Message-ID: <53847.patch.13c225567e92@nixpkgs.nixlore.dev>
In-Reply-To: <53847@nixpkgs.nixlore.dev>
References: <53847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53847/commits/13c225567e92d2c0e8c5d9401cb31df19ef30966
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glances/default.nix            | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/glances/default.nix b/pkgs/development/python-modules/glances/default.nix
index f25723e7ec72..b4a81d0b7f0c 100644
--- a/pkgs/development/python-modules/glances/default.nix
+++ b/pkgs/development/python-modules/glances/default.nix
@@ -2,8 +2,12 @@
 , psutil, setuptools, bottle, batinfo, pysnmp
 , hddtemp
 , unittest2
+# disabled by default since it triples the closure size (100MB -> 300MB)
+, graphSupport ? false, pygal ? null
 }:
 
+assert graphSupport -> pygal != null;
+
 buildPythonPackage rec {
   name = "glances-${version}";
   version = "3.0.2";
@@ -22,7 +26,16 @@ buildPythonPackage rec {
   doCheck = true;
 
   buildInputs = [ unittest2 ];
-  propagatedBuildInputs = [ psutil setuptools bottle batinfo pysnmp hddtemp ];
+  propagatedBuildInputs = [
+    psutil
+    setuptools
+    bottle
+    batinfo
+    pysnmp
+    hddtemp
+  ] ++ (lib.optionals graphSupport [
+    pygal
+  ]);
 
   preConfigure = ''
     sed -i 's/data_files\.append((conf_path/data_files.append(("etc\/glances"/' setup.py;
