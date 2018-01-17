From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] anbox: finalize android-image urls/shas
Date: Wed, 17 Jan 2018 06:13:36 +0000
Message-ID: <33970.patch.fd828d2d69c2@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/fd828d2d69c2a4c099990870ca157f559ba49afa
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/anbox/default.nix          | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index 8a24c78aa4da..10d0c7208a96 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -27,10 +27,26 @@
 
 }:
 let
-  images = {
-    "armv7l-linux" = "https://build.anbox.io/android-images/2017/06/12/android_1_armhf.img";
-    "aarch64-linux" = "https://build.anbox.io/android-images/2017/08/04/android_1_arm64.img";
-    "x86_64-linux" = "https://build.anbox.io/android-images/2017/07/13/android_3_amd64.img";
+  imgroot = "https://build.anbox.io/android-images";
+  android_image = {
+    "armv7l-linux" = {
+      url = "${imgroot}/2017/06/12/android_1_armhf.img";
+      sha256 = "1za4q6vnj8wgphcqpvyq1r8jg6khz7v6b7h6ws1qkd5ljangf1w5";
+    };
+    "aarch64-linux" = {
+      url = "${imgroot}/2017/08/04/android_1_arm64.img";
+      sha256 = "02yvgpx7n0w0ya64y5c7bdxilaiqj9z3s682l5s54vzfnm5a2bg5";
+    };
+    "x86_64-linux" = {
+      url = "${imgroot}/2017/07/13/android_3_amd64.img";
+      sha256 = "1l22pisan3kfq4hwpizxc24f8lr3m5hd6k69nax10rki9ljypji0";
+    };
+  }.${stdenv.system};
+  imgDrv = stdenv.mkDerivation {
+    name = "anbox-image-${stdenv.system}-${version}";
+    src = fetchurl {
+      inherit (android_image) url sha256;
+    };
   };
   version = "2018-01-06";
 in
@@ -46,6 +62,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [
+    imgDrv
     boost dbus dbus.lib dbus-cpp glib glm gmock gtest
     libcap libdrm libproperties-cpp libpthreadstubs libXdamage libXdmcp lxc
     mesa protobuf protobufc
