From: "Philip Lykke Carlsen" <plcplc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed indentation, maintainer reference, license reference
Date: Wed, 21 May 2014 19:12:06 +0000
Message-ID: <2713.patch.2153919ed5ec@nixpkgs.nixlore.dev>
In-Reply-To: <2713@nixpkgs.nixlore.dev>
References: <2713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2713/commits/2153919ed5ec90e1f73a0693ae52d4f538e3fbe6
X-GitHub-Login: plcplc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                | 1 +
 pkgs/applications/video/subtitleeditor/default.nix | 8 ++++----
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 80d0bed23dce..7f0f262f7e09 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -64,6 +64,7 @@
   pierron = "Nicolas B. Pierron <nixos@nbp.name>";
   piotr = "Piotr Pietraszkiewicz <ppietrasa@gmail.com>";
   pkmx = "Chih-Mao Chen <pkmx.tw@gmail.com>";
+  plcplc = "Philip Lykke Carlsen <plcplc@gmail.com>";
   pSub = "Pascal Wittmann <mail@pascal-wittmann.de>";
   qknight = "Joachim Schiele <js@lastlog.de>";
   raskin = "Michael Raskin <7c6f434c@mail.ru>";
diff --git a/pkgs/applications/video/subtitleeditor/default.nix b/pkgs/applications/video/subtitleeditor/default.nix
index c8f1f302e986..e0f3e086b2c9 100644
--- a/pkgs/applications/video/subtitleeditor/default.nix
+++ b/pkgs/applications/video/subtitleeditor/default.nix
@@ -14,14 +14,14 @@ stdenv.mkDerivation rec {
     desktop_file_utils enchant gnome.gtk gnome.gtkmm gstreamer gstreamermm
     gst_plugins_base gst_plugins_good intltool hicolor_icon_theme libsigcxx libxmlxx
     xdg_utils
-    ];
+  ];
 
   nativeBuildInputs = [ pkgconfig ];
 
   src = fetchurl {
     url = "http://download.gna.org/subtitleeditor/${ver_maj}/subtitleeditor-${ver_maj}.${ver_min}.tar.gz";
     md5 = "3c21ccd8296001dcb1a02c62396db1b6";
-    };
+  };
 
   doCheck = true;
 
@@ -34,8 +34,8 @@ stdenv.mkDerivation rec {
       to synchronise subtitles to voices.
       '';
     homepage = http://home.gna.org/subtitleeditor;
-    license = "GPLv3";
-    maintainers = "Philip Lykke Carlsen <plcplc@gmail.com>";
+    license = stdenv.lib.licences.gpl3;
+    maintainers = stdenv.lib.maintainers.plcplc;
     platforms = stdenv.lib.platforms.linux;
   };
 
