From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kf58: don't set obsolete KDE_DEFAULT_HOME This is the same as 07774208507ad34ad8b279006c5b7227afd0db95.
Date: Sun, 05 Apr 2015 12:26:43 +0000
Message-ID: <7178.patch.def899f40953@nixpkgs.nixlore.dev>
In-Reply-To: <7178@nixpkgs.nixlore.dev>
References: <7178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7178/commits/def899f409537f20e69be5f4025ccfc571a0edb5
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks-5.8/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks-5.8/default.nix b/pkgs/development/libraries/kde-frameworks-5.8/default.nix
index 03f2ec46e6c8..c050baf33cbc 100644
--- a/pkgs/development/libraries/kde-frameworks-5.8/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.8/default.nix
@@ -27,10 +27,7 @@ let
         enableParallelBuilding = drv.enableParallelBuilding or true;
         cmakeFlags =
           (drv.cmakeFlags or [])
-          ++ [ "-DBUILD_TESTING=OFF"
-            "-DKDE_DEFAULT_HOME=.kde5"
-            "-DKDE4_DEFAULT_HOME=.kde"
-          ]
+          ++ [ "-DBUILD_TESTING=OFF" ]
           ++ optional debug "-DCMAKE_BUILD_TYPE=Debug";
 
         meta =
