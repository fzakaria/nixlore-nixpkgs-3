From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.tifffile: actually run tests
Date: Thu, 11 Jan 2018 15:50:58 +0000
Message-ID: <33750.patch.f190a734adaa@nixpkgs.nixlore.dev>
In-Reply-To: <33750@nixpkgs.nixlore.dev>
References: <33750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33750/commits/f190a734adaacdacbd6084bd3365e9f233ffa46f
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tifffile/default.nix       | 31 ++++++++++---------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
index 067fa35c9dcc..3acc42ce2cc3 100644
--- a/pkgs/development/python-modules/tifffile/default.nix
+++ b/pkgs/development/python-modules/tifffile/default.nix
@@ -1,25 +1,28 @@
-{lib, stdenv, fetchFromGitHub, python, buildPythonPackage, isPyPy, isPy27, numpy, nose,
- enum34, pythonOlder, futures}:
+{ lib, stdenv, fetchPypi, buildPythonPackage, isPy27, pythonOlder
+, numpy, nose, enum34, futures }:
 
 buildPythonPackage rec {
   pname = "tifffile";
-  rev = "v0.13.0";
-  name = "${pname}-${rev}";
+  version = "0.13.0";
 
-  src = fetchFromGitHub {
-    owner = "blink1073";
-    repo = "tifffile";
-    inherit rev;
-    sha256 = "0adm1zf3b4gf8yjriidjnl9abcycqiy5bzannwyb8rcbh3jwdbzv";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1rqx2bar6dcsbmzq68mjh5bsyjzhbkqxi2dsv7j0vdbnjs5dfq9q";
   };
 
-  buildInputs = [ nose ];
-    
-  propagatedBuildInputs = [ numpy ] ++ lib.optional isPy27 futures ++ lib.optional (pythonOlder "3.0") enum34;
+  checkInputs = [ nose ];
+  checkPhase = ''
+    nosetests --exe -v --exclude="test_extension"
+  '';
 
-  meta = {
+  propagatedBuildInputs = [ numpy ]
+    ++ lib.optional isPy27 futures
+    ++ lib.optional (pythonOlder "3.0") enum34;
+
+  meta = with stdenv.lib; {
     description = "Read and write image data from and to TIFF files.";
     homepage = https://github.com/blink1073/tifffile;
-    maintainers = with lib.maintainers; [ lebastr ];
+    maintainers = [ maintainers.lebastr ];
+    license = licenses.bsd2;
   };
 }
