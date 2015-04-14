From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update IPython to 3.1.0
Date: Tue, 14 Apr 2015 13:20:39 +0000
Message-ID: <7380.patch.a82b56b9effb@nixpkgs.nixlore.dev>
In-Reply-To: <7380@nixpkgs.nixlore.dev>
References: <7380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7380/commits/a82b56b9effb3ad7ac1792489a829b6a16b9b9ac
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also updates pyzmq and tornado
---
 pkgs/shells/ipython/default.nix    |  7 ++++---
 pkgs/top-level/python-packages.nix | 10 +++++-----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/shells/ipython/default.nix b/pkgs/shells/ipython/default.nix
index 09b2d30ea7ca..47705a05cc87 100644
--- a/pkgs/shells/ipython/default.nix
+++ b/pkgs/shells/ipython/default.nix
@@ -13,12 +13,12 @@ assert qtconsoleSupport == true -> pyqt4 != null;
 assert pylabQtSupport == true -> pyqt4 != null;
 
 buildPythonPackage rec {
-  name = "ipython-2.3.1";
+  name = "ipython-3.1.0";
   namePrefix = "";
 
   src = fetchurl {
-    url = "http://pypi.python.org/packages/source/i/ipython/${name}.tar.gz";
-    sha256 = "1764gi5m3ff481rjk336cw6i2h4zlc0nxam9rc5m8m7yl9m4d61y";
+    url = "https://pypi.python.org/packages/source/i/ipython/${name}.tar.gz";
+    sha256 = "092nilrkr76l1mklnslgbw1cz7z1xabp1hz5s7cb30kgy39r482k";
   };
 
   propagatedBuildInputs = [
@@ -28,6 +28,7 @@ buildPythonPackage rec {
     pythonPackages.tornado
     pythonPackages.pyzmq
     pythonPackages.jinja2
+    pythonPackages.jsonschema
   ] ++ stdenv.lib.optionals qtconsoleSupport [
     pythonPackages.pygments
     pythonPackages.pyzmq
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f79ddea816d..6a09b57839ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13374,13 +13374,13 @@ let
 
 
   tornado = buildPythonPackage rec {
-    name = "tornado-3.2";
+    name = "tornado-4.1";
 
     propagatedBuildInputs = with self; [ backports_ssl_match_hostname_3_4_0_2 ];
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/t/tornado/${name}.tar.gz";
-      md5 = "bd83cee5f1a5c5e139e87996d00b251b";
+      md5 = "a06ea343375f2247344257ef691641f9";
     };
 
     doCheck = false;
@@ -13503,10 +13503,10 @@ let
   };
 
   pyzmq = buildPythonPackage rec {
-    name = "pyzmq-13.0.0";
+    name = "pyzmq-14.5.0";
     src = pkgs.fetchurl {
-      url = "http://pypi.python.org/packages/source/p/pyzmq/pyzmq-13.0.0.zip";
-      md5 = "fa2199022e54a393052d380c6e1a0934";
+      url = "http://pypi.python.org/packages/source/p/pyzmq/${name}.tar.gz";
+      md5 = "8d3351a8ca2ca2a272a3f96bcb963e41";
     };
     buildInputs = with self; [ pkgs.zeromq3 ];
     doCheck = false;
