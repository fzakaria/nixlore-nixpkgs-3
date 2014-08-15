From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] License + s/Dropbox/Copy
Date: Fri, 15 Aug 2014 18:39:29 +0000
Message-ID: <3617.patch.93bb27405177@nixpkgs.nixlore.dev>
In-Reply-To: <3617@nixpkgs.nixlore.dev>
References: <3617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3617/commits/93bb274051775ab72c2e75a3aa6912d2555689e7
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was a bit inspired by the dropbox package.
---
 pkgs/applications/networking/copy-com/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/copy-com/default.nix b/pkgs/applications/networking/copy-com/default.nix
index 0994afedbdc8..98679e9609ec 100755
--- a/pkgs/applications/networking/copy-com/default.nix
+++ b/pkgs/applications/networking/copy-com/default.nix
@@ -4,12 +4,12 @@ let
   arch = if stdenv.system == "x86_64-linux" then "x86_64"
     else if stdenv.system == "i686-linux" then "x86"
     else if stdenv.system == "armv6-linux" then "armv6h"
-    else throw "Dropbox client for: ${stdenv.system} not supported!";
+    else throw "Copy.com client for: ${stdenv.system} not supported!";
 
   interpreter = if stdenv.system == "x86_64-linux" then "ld-linux-x86-64.so.2"
     else if stdenv.system == "i686-linux" then "ld-linux.so.2"
     else if stdenv.system == "armv6-linux" then "ld-linux.so.2"
-    else throw "Dropbox client for: ${stdenv.system} not supported!";
+    else throw "Copy.com client for: ${stdenv.system} not supported!";
 
   appdir = "opt/copy";
   
@@ -50,7 +50,7 @@ in stdenv.mkDerivation {
     homepage = http://copy.com;
     description = "Copy.com Client";
     # Closed Source unfortunately.
-    # license = stdenv.lib.licenses.gpl3;
+    license = stdenv.lib.licenses.unfree;
     maintainers = with stdenv.lib.maintainers; [ nathan-gs ];
     # NOTE: Copy.com itself only works on linux, so this is ok.
     platforms = stdenv.lib.platforms.linux;
