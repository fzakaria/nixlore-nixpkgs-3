From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] procps: 3.2.8 -> 3.3.10
Date: Mon, 13 Apr 2015 16:25:36 +0000
Message-ID: <7363.patch.63675e8c2775@nixpkgs.nixlore.dev>
In-Reply-To: <7363@nixpkgs.nixlore.dev>
References: <7363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7363/commits/63675e8c2775932851cdccf2917c1bc11d157145
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/procps/default.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/procps/default.nix b/pkgs/os-specific/linux/procps/default.nix
index 9c894256413c..1e9081499d0b 100644
--- a/pkgs/os-specific/linux/procps/default.nix
+++ b/pkgs/os-specific/linux/procps/default.nix
@@ -1,22 +1,15 @@
 { stdenv, fetchurl, ncurses }:
 
 stdenv.mkDerivation {
-  name = "procps-3.2.8";
+  name = "procps-ng-3.3.10";
   
   src = fetchurl {
-    url = http://procps.sourceforge.net/procps-3.2.8.tar.gz;
+    url = "mirror://sourceforge/procps-ng/Production/${name}.tar.xz";
     sha256 = "0d8mki0q4yamnkk4533kx8mc0jd879573srxhg6r2fs3lkc6iv8i";
   };
-  
-  patches =
-    [ ./makefile.patch
-      ./procps-build.patch
-      ./gnumake3.82.patch
-      ./linux-ver-init.patch
-    ];
-    
+
   buildInputs = [ ncurses ];
-  
+
   makeFlags = "DESTDIR=$(out)";
 
   crossAttrs = {
@@ -26,5 +19,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = http://procps.sourceforge.net/;
     description = "Utilities that give information about processes using the /proc filesystem";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ wkennington ];
   };
 }
