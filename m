From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt5.multimedia: fix gstreamer support.
Date: Tue, 22 Sep 2015 17:42:49 +0000
Message-ID: <10003.patch.449b6028a64f@nixpkgs.nixlore.dev>
In-Reply-To: <10003@nixpkgs.nixlore.dev>
References: <10003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10003/commits/449b6028a64fae427fdce4abf126825bd8aaf260
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.4/default.nix b/pkgs/development/libraries/qt-5/5.4/default.nix
index 5862fb6708d1..136c352d1aa5 100644
--- a/pkgs/development/libraries/qt-5/5.4/default.nix
+++ b/pkgs/development/libraries/qt-5/5.4/default.nix
@@ -152,7 +152,7 @@ let
 
       multimedia = callPackage
         (
-          { qtSubmodule, base, declarative
+          { qtSubmodule, base, declarative, pkgconfig
           , alsaLib, gstreamer, gst_plugins_base, libpulseaudio
           }:
 
@@ -160,7 +160,7 @@ let
             name = "qtmultimedia";
             qtInputs = [ base declarative ];
             buildInputs = [
-              alsaLib gstreamer gst_plugins_base libpulseaudio
+              pkgconfig alsaLib gstreamer gst_plugins_base libpulseaudio
             ];
           }
         )
