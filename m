From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnome3.gitg: fix build using vala_0_42
Date: Sat, 06 Apr 2019 21:48:05 +0000
Message-ID: <59087.patch.1fa452535ed7@nixpkgs.nixlore.dev>
In-Reply-To: <59087@nixpkgs.nixlore.dev>
References: <59087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59087/commits/1fa452535ed7cb1906fd2136541917e6b19d8175
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in master but it's too much to patch in.
---
 pkgs/desktops/gnome-3/misc/gitg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/misc/gitg/default.nix b/pkgs/desktops/gnome-3/misc/gitg/default.nix
index 803465f62bb5..cb4c5c05cb0b 100644
--- a/pkgs/desktops/gnome-3/misc/gitg/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gitg/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchurl
 , fetchpatch
-, vala
+, vala_0_42
 , intltool
 , pkgconfig
 , gtk3
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     ninja
     pkgconfig
     python3
-    vala
+    vala_0_42 # fails build with 0.44, drop in >3.30.1
     wrapGAppsHook
   ];
 
