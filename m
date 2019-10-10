From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] mopidy-iris: 3.32.5 -> 3.33.0
Date: Thu, 10 Oct 2019 22:25:04 +0000
Message-ID: <70938.patch.0e906e20b332@nixpkgs.nixlore.dev>
In-Reply-To: <70938@nixpkgs.nixlore.dev>
References: <70938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70938/commits/0e906e20b332f900d256749ab864d9e4dbbd9dec
X-GitHub-Login: nixkoenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed dependencies were dropped in the following commits:
https://github.com/jaedb/Iris/commit/0c134459ea46799f535a56fb5908629856f2f6e5
https://github.com/jaedb/Iris/commit/4d649809007ab3ac9078af9c5e3022f6fd87eac6
https://github.com/jaedb/Iris/commit/c9861bc79cc65eb7a775fe35eda48d0c8115e9cb

Requests was added in:
https://github.com/jaedb/Iris/commit/28b5f69333f5769e5959df550f04ba6350e3ef9f

(cherry picked from commit 11f0d3673714b1a555665cf9fedd112be76ae793)
Fixed build.

ZHF: https://github.com/NixOS/nixpkgs/issues/56826
---
 pkgs/applications/audio/mopidy/iris.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
index 3e89101e0420..b8ae2d4a8998 100644
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ b/pkgs/applications/audio/mopidy/iris.nix
@@ -2,11 +2,11 @@
 
 pythonPackages.buildPythonApplication rec {
   pname = "Mopidy-Iris";
-  version = "3.32.5";
+  version = "3.33.0";
 
   src = pythonPackages.fetchPypi {
     inherit pname version;
-    sha256 = "0vs8x26zcakk6c31sc774h2lcdw3syp236vyymmx1jnfsh1jaqpn";
+    sha256 = "0g00rjkmsnza4gjjdm0cwrpw3gqvmjj58157dvrh7f8k7j0gdvdm";
   };
 
   propagatedBuildInputs = [
@@ -14,14 +14,10 @@ pythonPackages.buildPythonApplication rec {
     mopidy-local-images
   ] ++ (with pythonPackages; [
     configobj
-    pylast
-    spotipy
-    raven
+    requests
     tornado_4
   ]);
 
-  postPatch = "sed -i /tornado/d setup.py";
-
   # no tests implemented
   doCheck = false;
 
