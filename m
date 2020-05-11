From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jgmenu: optionally install a xfce4 panel plugin
Date: Mon, 11 May 2020 11:36:35 +0000
Message-ID: <87597.patch.be7b83b460a6@nixpkgs.nixlore.dev>
In-Reply-To: <87597@nixpkgs.nixlore.dev>
References: <87597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87597/commits/be7b83b460a6b90367885340121c2edf2a016389
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It is a contrib feature.
- Default to false.
---
 pkgs/applications/misc/jgmenu/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/misc/jgmenu/default.nix b/pkgs/applications/misc/jgmenu/default.nix
index 8588a05b1229..12aece3ba550 100644
--- a/pkgs/applications/misc/jgmenu/default.nix
+++ b/pkgs/applications/misc/jgmenu/default.nix
@@ -8,6 +8,9 @@
 , menu-cache
 , xorg
 , makeWrapper
+, enableXfcePanelApplet ? false
+, xfce
+, gtk3
 }:
 
 stdenv.mkDerivation rec {
@@ -35,6 +38,16 @@ stdenv.mkDerivation rec {
     xorg.libXinerama
     xorg.libXrandr
     python3Packages.python
+  ] ++ stdenv.lib.optionals enableXfcePanelApplet [
+    gtk3
+    xfce.libxfce4util
+    xfce.xfce4-panel
+  ];
+
+  configureFlags = [
+  ]
+  ++ stdenv.lib.optionals enableXfcePanelApplet [
+    "--with-xfce4-panel-applet"
   ];
 
   postFixup = ''
