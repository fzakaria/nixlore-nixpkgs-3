From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] dosbox: add myself as maintainer
Date: Fri, 20 Apr 2018 11:51:03 +0000
Message-ID: <39230.patch.58461d5d84db@nixpkgs.nixlore.dev>
In-Reply-To: <39230@nixpkgs.nixlore.dev>
References: <39230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39230/commits/58461d5d84db302d7c1bec34c4622003bec02ccc
X-GitHub-Login: joehealy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e6040e3ece5c10fb308d950dfdbbd14718337fc)
---
 pkgs/misc/emulators/dosbox/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox/default.nix b/pkgs/misc/emulators/dosbox/default.nix
index 454427c9066b..2c4300089299 100644
--- a/pkgs/misc/emulators/dosbox/default.nix
+++ b/pkgs/misc/emulators/dosbox/default.nix
@@ -43,9 +43,10 @@ stdenv.mkDerivation rec {
      cp ${desktopItem}/share/applications/* $out/share/applications
   '';
 
-  meta = {
+  meta = with lib; {
     homepage = http://www.dosbox.com/;
     description = "A DOS emulator";
-    platforms = stdenv.lib.platforms.unix;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ matthewbauer ];
   };
 }
