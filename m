From: "wmapp" <wmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Use sct repo at wmapp instead of blog src
Date: Fri, 22 Jul 2016 00:46:38 +0000
Message-ID: <17163.patch.fcc9ec06a8b9@nixpkgs.nixlore.dev>
In-Reply-To: <17163@nixpkgs.nixlore.dev>
References: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163/commits/fcc9ec06a8b9a12884fbec8af119f7dc4d498def
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/sct/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/X11/sct/default.nix b/pkgs/tools/X11/sct/default.nix
index e4b8238780ce..1d1b1fb24800 100644
--- a/pkgs/tools/X11/sct/default.nix
+++ b/pkgs/tools/X11/sct/default.nix
@@ -1,10 +1,11 @@
-{stdenv, fetchurl, libX11, libXrandr}:
+{stdenv, fetchgit, libX11, libXrandr}:
 stdenv.mkDerivation rec {
   name = "sct";
   buildInputs = [libX11 libXrandr];
-  src = fetchurl {
-    url = http://www.tedunangst.com/flak/files/sct.c;
-    sha256 = "1321ajd1ph0hyj6pi76ylfcb1csj100lqflrb7n44ni5ybxmy3j2";
+  src = fetchgit {
+    url = git://github.com/wmapp/sct.git;
+    rev = "be00d189f491b9100233b3a623b026bbffccb18e";
+    sha256 = "1bivy0sl5v1jsq4jbq6p9hplz6cvw4nx9rc96p2kxsg506rqllc5";
     
     # Discussion regarding the checksum and the source code can be found in issue #17163 
     # The code seems unmaintained, yet an unknown (probably small change) in the code caused 
