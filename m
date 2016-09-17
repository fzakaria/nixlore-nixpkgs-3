From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-settings: 4.12.0 -> 4.12.1
Date: Sat, 17 Sep 2016 13:01:37 +0000
Message-ID: <18698.patch.61554b15f5ba@nixpkgs.nixlore.dev>
In-Reply-To: <18698@nixpkgs.nixlore.dev>
References: <18698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18698/commits/61554b15f5ba56b7e25f97eefe6ff1c9ccc7e8cb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/xfce4-settings.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-settings.nix b/pkgs/desktops/xfce/core/xfce4-settings.nix
index f6f7c4c3a54b..8e3998c05f22 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings.nix
@@ -3,21 +3,25 @@
 let
   p_name  = "xfce4-settings";
   ver_maj = "4.12";
-  ver_min = "0";
+  ver_min = "1";
 in
 stdenv.mkDerivation rec {
   name = "${p_name}-${ver_maj}.${ver_min}";
 
   src = fetchurl {
     url = "mirror://xfce/src/xfce/${p_name}/${ver_maj}/${name}.tar.bz2";
-    sha256 = "108za1cmjslwzkdl76x9kwxkq8z734kg9nz8rxk057f10pqwxgh4";
+    sha256 = "0x35i1cvkqp0hib1knwa58mckdwrfbhaisz4bsx6bbbx385llj7n";
   };
 
   patches = [ ./xfce4-settings-default-icon-theme.patch ];
 
+  nativeBuildInputs =
+    [ pkgconfig intltool
+    ];
+
   buildInputs =
-    [ pkgconfig intltool exo gtk libxfce4util libxfce4ui libglade upower
-      xfconf xorg.libXi xorg.libXcursor libwnck libnotify libxklavier garcon
+    [ exo gtk libxfce4util libxfce4ui libglade upower xfconf
+      xorg.libXi xorg.libXcursor libwnck libnotify libxklavier garcon
     ]; #TODO: optional packages
 
   configureFlags = [ "--enable-pluggable-dialogs" "--enable-sound-settings" ];
