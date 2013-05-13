From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbox: upgrade to 3.5.0
Date: Mon, 13 May 2013 02:36:44 +0000
Message-ID: <530.patch.170543747fd3@nixpkgs.nixlore.dev>
In-Reply-To: <530@nixpkgs.nixlore.dev>
References: <530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530/commits/170543747fd32a095db4fd549dc0e74d0297a9c2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/openbox/default.nix          | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/openbox/default.nix b/pkgs/applications/window-managers/openbox/default.nix
index 016325140e05..e8314ef1b433 100644
--- a/pkgs/applications/window-managers/openbox/default.nix
+++ b/pkgs/applications/window-managers/openbox/default.nix
@@ -1,13 +1,19 @@
-{ stdenv, fetchurl, pkgconfig, glib, pango, libxml2, libXau }:
+{ stdenv, fetchurl, pkgconfig
+, libxml2, libXinerama, libXcursor, libXau, libXrandr
+, imlib2, pango, libstartup_notification }:
 
 stdenv.mkDerivation rec {
-  name = "openbox-3-4-11-2";
+  name = "openbox-3.5.0";
 
-  buildInputs = [ pkgconfig glib pango libxml2 libXau ];
+  buildInputs = [
+    pkgconfig libxml2
+    libXinerama libXcursor libXau libXrandr
+    imlib2 pango libstartup_notification
+  ];
 
   src = fetchurl {
-    url = http://openbox.org/dist/openbox/openbox-3.4.11.2.tar.gz;
-    sha256 = "2e7579389c30e6bb08cc721a2c1af512e049fec2670e71715aa1c4e129ec349d";
+    url = "http://openbox.org/dist/openbox/${name}.tar.gz";
+    sha256 = "02pa1wa2rzvnq1z3xchzafc96hvp3537jh155q8acfhbacb01abg";
   };
 
   meta = {
