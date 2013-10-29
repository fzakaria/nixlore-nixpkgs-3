From: =?utf-8?q?Chadda=C3=AF_Fouch=C3=A9?= <chaddai.fouche@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Adjust kvirc/default.nix to better use stdenv.lib
Date: Tue, 29 Oct 2013 22:45:42 +0000
Message-ID: <1146.patch.1d9632cac851@nixpkgs.nixlore.dev>
In-Reply-To: <1146@nixpkgs.nixlore.dev>
References: <1146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1146/commits/1d9632cac851fe20ce70fa14bfbc232800753a8e
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/kvirc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/kvirc/default.nix b/pkgs/applications/networking/irc/kvirc/default.nix
index 3494168497f3..0cf04a9431a3 100644
--- a/pkgs/applications/networking/irc/kvirc/default.nix
+++ b/pkgs/applications/networking/irc/kvirc/default.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "Graphic IRC client with Qt";
-    license = "GPL";
+    license = licences.gpl3;
     homepage = http://www.kvirc.net/;
-    platforms   = with stdenv.lib.platforms; linux;
+    platforms   = platforms.linux;
   };
 }
