From: "nawal husnoo" <nawal@husnoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bluez install gatttools
Date: Sun, 05 Mar 2017 21:02:52 +0000
Message-ID: <23540.patch.87024a572449@nixpkgs.nixlore.dev>
In-Reply-To: <23540@nixpkgs.nixlore.dev>
References: <23540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23540/commits/87024a57244937002657e6899185d1017a54ab88
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bluez/bluez5_28.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/bluez/bluez5_28.nix b/pkgs/os-specific/linux/bluez/bluez5_28.nix
index 11aee0d88f2c..ec302dead4ea 100644
--- a/pkgs/os-specific/linux/bluez/bluez5_28.nix
+++ b/pkgs/os-specific/linux/bluez/bluez5_28.nix
@@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
       readline libsndfile udev libical
       # Disables GStreamer; not clear what it gains us other than a
       # zillion extra dependencies.
-      # gstreamer gst-plugins-base 
+      # gstreamer gst_plugins_base 
     ];
 
   preConfigure = ''
@@ -51,6 +51,7 @@ in stdenv.mkDerivation rec {
   # FIXME: Move these into a separate package to prevent Bluez from
   # depending on Python etc.
   postInstall = ''
+    cp ./attrib/gatttool $out/bin/gatttool
     mkdir $out/test
     cp -a test $out
     pushd $out/test
