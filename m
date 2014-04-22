From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] steam: add optional java support
Date: Tue, 22 Apr 2014 23:19:26 +0000
Message-ID: <2355.patch.964e9afae92d@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355/commits/964e9afae92d04935f54ad0454f91973e669adc6
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index d7b8437450df..67f69aa40670 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -1,4 +1,4 @@
-{ buildFHSChrootEnv }:
+{ buildFHSChrootEnv, config }:
 
 buildFHSChrootEnv {
   name = "steam";
@@ -13,7 +13,9 @@ buildFHSChrootEnv {
       pkgs.python
       pkgs.gnome2.zenity
       pkgs.xdg_utils
-    ];
+    ]
+    ++ (if config.steam.java or false then [ pkgs.jdk ] else [ ])
+    ;
 
   multiPkgs = pkgs:
       [ pkgs.cairo
@@ -23,6 +25,7 @@ buildFHSChrootEnv {
         pkgs.pango
 
         pkgs.freetype
+        pkgs.fontconfig
         pkgs.xlibs.libICE
         pkgs.xlibs.libSM
         pkgs.xlibs.libX11
@@ -41,9 +44,11 @@ buildFHSChrootEnv {
         pkgs.xlibs.libXtst
         pkgs.xlibs.libXxf86vm
 
+        pkgs.ffmpeg
         pkgs.libpng12
         pkgs.mesa
         pkgs.SDL
+        pkgs.SDL2
 
         pkgs.libgcrypt
         pkgs.zlib
