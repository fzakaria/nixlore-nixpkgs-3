From: "Maurizio Di Pietro" <dc1mdp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chase: avoided using fq attribute names
Date: Fri, 06 Jan 2017 00:23:15 +0000
Message-ID: <21700.patch.ba9803079c93@nixpkgs.nixlore.dev>
In-Reply-To: <21700@nixpkgs.nixlore.dev>
References: <21700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21700/commits/ba9803079c93799f66b0f0ac6800f883e2fb479e
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/chase/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/chase/default.nix b/pkgs/tools/system/chase/default.nix
index 15d2b16faee6..ebad69339366 100644
--- a/pkgs/tools/system/chase/default.nix
+++ b/pkgs/tools/system/chase/default.nix
@@ -14,14 +14,14 @@ stdenv.mkDerivation rec {
   makeFlags = [ "-e" ];
   makeFlagsArray="LIBS=-lgc";
 
-  meta = {
+  meta = with stdenv.lib ; {
     description = "Follow a symlink and print out its target file";
     longDescription = ''
     A commandline program that chases symbolic filesystems links to the original file
     '';
     homepage = "https://qa.debian.org/developer.php?login=rotty%40debian.org";
-    license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = [ stdenv.lib.maintainers.polyrod ];
-    platforms = stdenv.lib.platforms.all;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.polyrod ];
+    platforms = platforms.all;
   };
 }
