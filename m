From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/83] wxcam: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:23 +0000
Message-ID: <38858.patch.f4ca07f7cd2e@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/f4ca07f7cd2ef57d90f9317e2ba5f730c6c534c3
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/wxcam/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix           | 2 --
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/wxcam/default.nix b/pkgs/applications/video/wxcam/default.nix
index 24e99d78c486..6507b4cf2d00 100644
--- a/pkgs/applications/video/wxcam/default.nix
+++ b/pkgs/applications/video/wxcam/default.nix
@@ -2,8 +2,8 @@
 , pkgconfig
 , intltool
 , libX11, libXv, libSM
-, gtk, libglade
-, wxGTK
+, libglade
+, wxGTK_3
 , perlXMLParser
 , xvidcore
 , mjpegtools
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = with stdenv.lib;
-  [ pkgconfig intltool libX11 libXv libSM gtk libglade wxGTK perlXMLParser xvidcore mjpegtools alsaLib libv4l cimg ];
+  [ pkgconfig intltool libX11 libXv libSM libglade wxGTK_3 perlXMLParser xvidcore mjpegtools alsaLib libv4l cimg ];
 
   NIX_CFLAGS_COMPILE="-I ${cimg}/include/cimg";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 347aa2cc1069..7d9092af6342 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18639,8 +18639,6 @@ with pkgs;
 
   wxcam = callPackage ../applications/video/wxcam {
     inherit (gnome2) libglade;
-    wxGTK = wxGTK28;
-    gtk = gtk2;
   };
 
   x11vnc = callPackage ../tools/X11/x11vnc { };
