From: "wmapp" <wmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Accidental commit in the wrong branch. Reverting. Sorry for any inconvenience caused!
Date: Fri, 22 Jul 2016 00:46:39 +0000
Message-ID: <17163.patch.57124eab33ab@nixpkgs.nixlore.dev>
In-Reply-To: <17163@nixpkgs.nixlore.dev>
References: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163/commits/57124eab33abaa13eb39497447711338118b1c40
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/sct/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/X11/sct/default.nix b/pkgs/tools/X11/sct/default.nix
index 1d1b1fb24800..e4b8238780ce 100644
--- a/pkgs/tools/X11/sct/default.nix
+++ b/pkgs/tools/X11/sct/default.nix
@@ -1,11 +1,10 @@
-{stdenv, fetchgit, libX11, libXrandr}:
+{stdenv, fetchurl, libX11, libXrandr}:
 stdenv.mkDerivation rec {
   name = "sct";
   buildInputs = [libX11 libXrandr];
-  src = fetchgit {
-    url = git://github.com/wmapp/sct.git;
-    rev = "be00d189f491b9100233b3a623b026bbffccb18e";
-    sha256 = "1bivy0sl5v1jsq4jbq6p9hplz6cvw4nx9rc96p2kxsg506rqllc5";
+  src = fetchurl {
+    url = http://www.tedunangst.com/flak/files/sct.c;
+    sha256 = "1321ajd1ph0hyj6pi76ylfcb1csj100lqflrb7n44ni5ybxmy3j2";
     
     # Discussion regarding the checksum and the source code can be found in issue #17163 
     # The code seems unmaintained, yet an unknown (probably small change) in the code caused 
