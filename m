From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] anbox: image platforms now reflect stdenv.system
Date: Wed, 17 Jan 2018 06:13:32 +0000
Message-ID: <33970.patch.cf1eb55309d3@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/cf1eb55309d3bf3bd754886b5b420f0971bae5b4
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows auto-selection by images.${stdenv.system}
---
 pkgs/applications/virtualization/anbox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index b1da31500309..348f1cb67fa9 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -28,9 +28,9 @@
 }:
 let
     images = {
-        "armhf" = "https://build.anbox.io/android-images/2017/06/12/android_1_armhf.img";
-        "arm64" = "https://build.anbox.io/android-images/2017/08/04/android_1_arm64.img";
-        "amd64" = "https://build.anbox.io/android-images/2017/07/13/android_3_amd64.img";
+        "armv7l-linux" = "https://build.anbox.io/android-images/2017/06/12/android_1_armhf.img";
+        "aarch64-linux" = "https://build.anbox.io/android-images/2017/08/04/android_1_arm64.img";
+        "x86_64-linux" = "https://build.anbox.io/android-images/2017/07/13/android_3_amd64.img";
     };
     version = "2018-01-06";
 in
