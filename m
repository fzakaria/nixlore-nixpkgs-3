From: "Andrew Scott" <3648487+ayyjayess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] add suggestions
Date: Wed, 31 Jan 2018 15:04:14 +0000
Message-ID: <34458.patch.9f32d0f6dd42@nixpkgs.nixlore.dev>
In-Reply-To: <34458@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458/commits/9f32d0f6dd4282ad75a162dcfa7b04899e9d78f0
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sacad/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/sacad/default.nix b/pkgs/tools/misc/sacad/default.nix
index 4ba46300f578..726ff282950f 100644
--- a/pkgs/tools/misc/sacad/default.nix
+++ b/pkgs/tools/misc/sacad/default.nix
@@ -1,7 +1,7 @@
-{ pkgs, jpegoptim, optipng }:
-
+{ stdenv, python3, jpegoptim, optipng }:
+with python3.pkgs;
 let
-  inherit (pkgs.python3.pkgs) buildPythonApplication fetchPypi;
+  inherit (python3.pkgs) buildPythonApplication fetchPypi;
 in
 buildPythonApplication rec {
   pname = "sacad";
@@ -13,9 +13,7 @@ buildPythonApplication rec {
     sha256 = "1vb2y18lmsm742pwff9164plbji3vjmx06accc84vws1nv7d1rzg";
   };
 
-  doCheck = false;
-
-  propagatedBuildInputs = with pkgs.python3.pkgs; [
+  propagatedBuildInputs = with python3.pkgs; [
     aiohttp
     appdirs
     cssselect
@@ -28,10 +26,12 @@ buildPythonApplication rec {
     optipng
   ];
 
+  doCheck = false;
+
   meta = {
     description = "Smart Automatic Cover Art Downloader";
-    license = pkgs.stdenv.lib.licenses.mpl20;
+    license = stdenv.lib.licenses.mpl20;
     homepage = https://github.com/desbma/sacad;
-    maintainers = with pkgs.stdenv.lib.maintainers; [ ayyjayess ];
+    maintainers = with stdenv.lib.maintainers; [ ayyjayess ];
   };
 }
