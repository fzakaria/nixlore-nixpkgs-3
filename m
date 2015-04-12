From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] gst-plugins-base: Separate non-Linux dependencies.
Date: Sun, 12 Apr 2015 06:45:17 +0000
Message-ID: <7334.patch.3a8fb0994283@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/3a8fb09942837c61193e40d20db895dcca3fdf16
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ALSA is only relevant on systems running with a Linux kernel, and
cdparanoia and libXv are *nix/BeOS-only. We could have more fine-grained
checks here and also add exceptions for other plugins, but the base
package is usually the one used by most packages, such as webkitgtk.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/gstreamer/base/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 61e0762826a3..8f566a11b188 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -3,6 +3,8 @@
 , cdparanoia, libvisual
 }:
 
+with stdenv.lib;
+
 stdenv.mkDerivation rec {
   name = "gst-plugins-base-1.4.5";
 
@@ -23,10 +25,8 @@ stdenv.mkDerivation rec {
     pkgconfig python gobjectIntrospection
   ];
 
-  buildInputs = [
-    orc alsaLib libXv pango libtheora
-    cdparanoia libvisual
-  ];
+  buildInputs = [ orc pango libtheora libvisual ]
+             ++ optionals (!(stdenv ? cross)) [ alsaLib cdparanoia libXv ];
 
   propagatedBuildInputs = [ gstreamer ];
 
