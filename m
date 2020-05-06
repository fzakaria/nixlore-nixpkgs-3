From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] Apply suggestions from code review
Date: Wed, 06 May 2020 04:52:45 +0000
Message-ID: <87054.patch.b37b540c3423@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/b37b540c34237bf671d0b2a6d1b1d580007e2ccb
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/themix/icons-papirus/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/themix/icons-papirus/default.nix b/pkgs/applications/misc/themix/icons-papirus/default.nix
index 626ac3c54781..8929ee585971 100644
--- a/pkgs/applications/misc/themix/icons-papirus/default.nix
+++ b/pkgs/applications/misc/themix/icons-papirus/default.nix
@@ -2,7 +2,6 @@
 
 stdenv.mkDerivation rec {
   pname = "themix-icons-papirus";
-
   inherit (themix-gui) version src;
 
   patches = [
@@ -38,12 +37,7 @@ stdenv.mkDerivation rec {
 
   installTargets = "install_icons_papirus";
 
-  meta = {
+  meta = themix-gui.meta // {
     description = "Papirus icons plugin for Themix GUI designer";
-    inherit (themix-gui.meta)
-    homepage
-    license
-    maintainers
-    platforms;
   };
 }
