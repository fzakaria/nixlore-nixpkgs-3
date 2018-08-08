From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] librealsense: correct meta.platforms
Date: Wed, 08 Aug 2018 20:25:39 +0000
Message-ID: <44755.patch.222f6615ff16@nixpkgs.nixlore.dev>
In-Reply-To: <44755@nixpkgs.nixlore.dev>
References: <44755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44755/commits/222f6615ff167757c192e314130d43834d76e6dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librealsense/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index 8bd427f7f6a7..84fb600d88e3 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/IntelRealSense/librealsense;
     license = licenses.asl20;
     maintainers = with maintainers; [ brian-dawn ];
-    platforms = intersectLists platforms.unix platforms.x86_64;
+    platforms = ["i686-linux" "x86_64-linux" "x86_64-darwin"];
   };
 }
