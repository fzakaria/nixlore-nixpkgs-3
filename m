From: "=" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated GNU APL to 1.5
Date: Sun, 05 Apr 2015 18:14:16 +0000
Message-ID: <7192.patch.c06b50339ab8@nixpkgs.nixlore.dev>
In-Reply-To: <7192@nixpkgs.nixlore.dev>
References: <7192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7192/commits/c06b50339ab824dca911fbbf3336db3fb70c805b
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plus also did a bit of meta nitpick
---
 pkgs/development/interpreters/gnu-apl/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/gnu-apl/default.nix b/pkgs/development/interpreters/gnu-apl/default.nix
index 8600d17f3665..687b7319cf48 100644
--- a/pkgs/development/interpreters/gnu-apl/default.nix
+++ b/pkgs/development/interpreters/gnu-apl/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "gnu-apl-${version}";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchurl {
     url = "mirror://gnu/apl/apl-${version}.tar.gz";
-    sha256 = "0fl9l4jb5wpnb54kqkphavi657z1cv15h9qj2rqy2shf33dk3nk9";
+    sha256 = "0h4diq3wfbdwxp5nm0z4b0p1zq13lwip0y7v28r9v0mbbk8xsfh1";
   };
 
   buildInputs = [ liblapack readline gettext ncurses ];
@@ -16,12 +16,13 @@ stdenv.mkDerivation rec {
     find $out/share/doc/support-files -name 'Makefile*' -delete
   '';
 
-  meta = {
-    description = "Free interpreter for the APL programming language.";
+  meta = with stdenv.lib; {
+    description = "Free interpreter for the APL programming language";
     homepage    = http://www.gnu.org/software/apl/;
-    license     = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [ kovirobi ];
+    license     = licenses.gpl3Plus;
+    maintainers = [ maintainers.kovirobi ];
     platforms   = stdenv.lib.platforms.linux;
+    inherit version;
 
     longDescription = ''
       GNU APL is a free interpreter for the programming language APL, with an
