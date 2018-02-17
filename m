From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] pebble-sdk: Cleanups from PR comments.
Date: Sat, 17 Feb 2018 20:26:21 +0000
Message-ID: <35083.patch.1051cc3fd346@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/1051cc3fd34647c3c09d62a343a7f4fb16e4759c
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/pebblesdk/default.nix        | 2 +-
 pkgs/development/mobile/pebblesdk/pebble-libs.nix    | 6 +++---
 pkgs/development/python-modules/peewee/default.nix   | 4 ++--
 pkgs/development/python-modules/pyqrcode/default.nix | 6 +++---
 pkgs/development/python-modules/wsgiref/default.nix  | 2 +-
 5 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/mobile/pebblesdk/default.nix b/pkgs/development/mobile/pebblesdk/default.nix
index 1c4e76ca5832..6ca7aa0545a4 100644
--- a/pkgs/development/mobile/pebblesdk/default.nix
+++ b/pkgs/development/mobile/pebblesdk/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     homepage = https://developer.pebble.com/sdk;
     description = "SDK to build applications for the Pebble smartwatch";
 
-    license = https://developer.pebble.com/legal/sdk-license/;
+    license = licenses.unfree; # https://developer.pebble.com/legal/sdk-license/
 
     # It's supported on other platforms, but I can't easily test them.
     platforms = platforms.linux;
diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
index c166504c4fd5..ecce24a76ae0 100644
--- a/pkgs/development/mobile/pebblesdk/pebble-libs.nix
+++ b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
@@ -11,13 +11,13 @@ rec {
       sha256 = "16n69xxma7k8mhl8birdwa0fsqvf902g08s80mjb477s4dcxrvaz";
     };
 
-    # Tries and fails to pull in pytest-mock
+    # The libpebble distribution on pypi doesn't include tests.
     doCheck = false;
 
     propagatedBuildInputs = [ enum34 pyserial six websocket_client ];
 
     meta = with lib; {
-      homepage = "";
+      homepage = https://github.com/pebble/libpebble2;
       license = licenses.mit;
       description = "Library for communicating with pebbles over pebble protocol";
     };
@@ -48,7 +48,7 @@ rec {
       wsgiref
     ];
 
-    patchPhase = ''
+    prePatch = ''
       substituteInPlace requirements.txt --replace "==" ">="
     '';
 
diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
index daccb0c277a7..ba706d182ed7 100644
--- a/pkgs/development/python-modules/peewee/default.nix
+++ b/pkgs/development/python-modules/peewee/default.nix
@@ -11,13 +11,13 @@ buildPythonPackage rec {
     sha256 = "1l99j1pa6ijxd42xdwgl72w8apa34c03ixw2dcmfdkcfrz4s2wj5";
   };
 
-  # Tries and fails to pull in pytest-mock
+  # The peewee distribution on pypi doesn't include tests.
   doCheck = false;
 
   meta = with lib; {
     homepage = https://github.com/coleifer/peewee;
     license = licenses.mit;
-    description = "a small, expressive orm";
+    description = "A small, expressive orm";
   };
 }
 
diff --git a/pkgs/development/python-modules/pyqrcode/default.nix b/pkgs/development/python-modules/pyqrcode/default.nix
index 5b7f8ff48375..0e1bc496a8c9 100644
--- a/pkgs/development/python-modules/pyqrcode/default.nix
+++ b/pkgs/development/python-modules/pyqrcode/default.nix
@@ -12,10 +12,10 @@ buildPythonPackage rec {
     sha256 = "1m9ln8k9v7dfbh1i81225hx5mdsh8mpf9g7r4wpbfmiyfcs7dgzx";
   };
 
-  meta = {
+  meta = with lib; {
     description = "A QR code generator written purely in Python with SVG, EPS, PNG and terminal output";
-    home = "https://pypi.python.org/pypi/PyQRCode/";
-    license = "bsd";
+    homepage = https://pypi.python.org/pypi/PyQRCode/;
+    license = licenses.bsd3;
   };
 }
 
diff --git a/pkgs/development/python-modules/wsgiref/default.nix b/pkgs/development/python-modules/wsgiref/default.nix
index 7e6f74a24ea3..b574ef81a66c 100644
--- a/pkgs/development/python-modules/wsgiref/default.nix
+++ b/pkgs/development/python-modules/wsgiref/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = https://pypi.python.org/pypi/wsgiref;
-    license = "PSF or ZPL";
+    license = with licenses; [ psfl zpl21 ];
     description = "WSGI (PEP 333) Reference Library";
   };
 }
