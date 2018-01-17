From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] gmock notice
Date: Wed, 17 Jan 2018 06:13:33 +0000
Message-ID: <33970.patch.a9e14fc6c7cd@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/a9e14fc6c7cd5f4a04908973487401fe2e9f6508
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/anbox/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index 348f1cb67fa9..8a24c78aa4da 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -27,12 +27,12 @@
 
 }:
 let
-    images = {
-        "armv7l-linux" = "https://build.anbox.io/android-images/2017/06/12/android_1_armhf.img";
-        "aarch64-linux" = "https://build.anbox.io/android-images/2017/08/04/android_1_arm64.img";
-        "x86_64-linux" = "https://build.anbox.io/android-images/2017/07/13/android_3_amd64.img";
-    };
-    version = "2018-01-06";
+  images = {
+    "armv7l-linux" = "https://build.anbox.io/android-images/2017/06/12/android_1_armhf.img";
+    "aarch64-linux" = "https://build.anbox.io/android-images/2017/08/04/android_1_arm64.img";
+    "x86_64-linux" = "https://build.anbox.io/android-images/2017/07/13/android_3_amd64.img";
+  };
+  version = "2018-01-06";
 in
 stdenv.mkDerivation {
   name = "anbox-${version}";
@@ -53,6 +53,8 @@ stdenv.mkDerivation {
     SDL2 SDL2_image
   ];
 
+  # see https://github.com/volth/nixpkgs/blob/5591b05bd5986ad94df34973841558a64c78fe98/pkgs/applications/virtualization/anbox/default.nix#L21
+  # regarding gmock
   patchPhase = ''
     sed -i '/GMock/d' CMakeLists.txt
 
