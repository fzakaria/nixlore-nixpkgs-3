From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uvcdynctrl: nitpicks
Date: Wed, 25 Oct 2017 21:47:55 +0000
Message-ID: <30806.patch.bca26dbc6757@nixpkgs.nixlore.dev>
In-Reply-To: <30806@nixpkgs.nixlore.dev>
References: <30806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30806/commits/bca26dbc675704b20f05b62e70d99cce2c9d44c5
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/uvcdynctrl/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/uvcdynctrl/default.nix b/pkgs/os-specific/linux/uvcdynctrl/default.nix
index 36a8a50a5ce9..1a40ec50c999 100644
--- a/pkgs/os-specific/linux/uvcdynctrl/default.nix
+++ b/pkgs/os-specific/linux/uvcdynctrl/default.nix
@@ -15,15 +15,16 @@ stdenv.mkDerivation rec {
   buildInputs = [ libxml2 ];
 
   prePatch = ''
-    sed -i "s|/etc/udev|$out/etc/udev|g" uvcdynctrl/CMakeLists.txt
-    sed -i "s|/lib/udev|$out/lib/udev|g" uvcdynctrl/CMakeLists.txt
+    substituteInPlace uvcdynctrl/CMakeLists.txt \
+      --replace "/etc/udev" "$out/etc/udev" \
+      --replace "/lib/udev" "$out/lib/udev"
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A simple interface for devices supported by the linux UVC driver";
     homepage = http://guvcview.sourceforge.net;
-    license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = [ stdenv.lib.maintainers.puffnfresh ];
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.puffnfresh ];
+    platforms = platforms.linux;
   };
 }
