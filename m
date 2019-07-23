From: "Aria Edmonds" <aria@ar1as.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] upgrade commit and add jansson to buildInputs
Date: Tue, 23 Jul 2019 12:15:55 +0000
Message-ID: <65300.patch.54b7a5490105@nixpkgs.nixlore.dev>
In-Reply-To: <65300@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300/commits/54b7a5490105142a3319e7c10dc92fbfe5a891ce
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/head.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/head.nix b/pkgs/applications/editors/emacs/head.nix
index 812e7df02bb1..6a36e3f319e8 100644
--- a/pkgs/applications/editors/emacs/head.nix
+++ b/pkgs/applications/editors/emacs/head.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, ncurses, xlibsWrapper, libXaw, libXpm
 , Xaw3d, libXcursor,  pkgconfig, gettext, libXft, dbus, libpng, libjpeg, libungif
 , libtiff, librsvg, gconf, libxml2, imagemagick, gnutls, libselinux
-, alsaLib, cairo, acl, gpm, AppKit, GSS, ImageIO, m17n_lib, libotf
+, alsaLib, cairo, acl, gpm, AppKit, GSS, ImageIO, m17n_lib, libotf, jansson
 , fetchFromGitHub
 , systemd ? null
 , withX ? !stdenv.isDarwin
@@ -38,8 +38,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "emacs-mirror";
     repo = "emacs";
-    rev = "dfb0ba79b5f41ca6fed25a03d2a5cd6996ec4753";
-    sha256 = "0cr8mlcxyib4rd8xj65hb1wxwlmppgg4823z7h3dbbxi273gz5b0";
+    rev = "dd162a3f2264940e3e329d0bfb195f56d00ed08f";
+    sha256 = "17gc4cfyazag2p601l3pkxad5153rwf5503y07x2l48ndc784mx9";
   };
 
   enableParallelBuilding = true;
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional (withX && (withGTK3 || withXwidgets)) wrapGAppsHook;
 
   buildInputs =
-    [ ncurses gconf libxml2 gnutls alsaLib acl gpm gettext ]
+    [ ncurses gconf libxml2 gnutls alsaLib acl gpm gettext jansson ]
     ++ lib.optionals stdenv.isLinux [ dbus libselinux systemd ]
     ++ lib.optionals withX
       [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg libungif libtiff librsvg libXft
