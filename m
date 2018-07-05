From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cataclysm-dda{,-git}: add mnacamura as maintainer
Date: Thu, 05 Jul 2018 18:16:18 +0000
Message-ID: <43080.patch.030cbaff7fe7@nixpkgs.nixlore.dev>
In-Reply-To: <43080@nixpkgs.nixlore.dev>
References: <43080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43080/commits/030cbaff7fe7b003acf2f117ad0867dfb473310b
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/common.nix  | 1 +
 pkgs/games/cataclysm-dda/default.nix | 4 ++--
 pkgs/games/cataclysm-dda/git.nix     | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index 389a9a61394b..6a08a7755450 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -59,6 +59,7 @@ let
       '';
       homepage = https://cataclysmdda.org/;
       license = licenses.cc-by-sa-30;
+      maintainers = with maintainers; [ mnacamura ];
       platforms = platforms.unix;
     };
   };
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 36b62f538844..3ddac8f3fc7a 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (common // rec {
   # Disable, possible problems with hydra
   #enableParallelBuilding = true;
 
-  meta = common.meta // {
-    maintainers = with stdenv.lib.maintainers; [ skeidel ];
+  meta = with stdenv.lib.maintainers; common.meta // {
+    maintainers = common.meta.maintainers ++ [ skeidel ];
   };
 })
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 01c0084d7904..c8f031d31942 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (common // rec {
   # make: *** [Makefile:687: obj/tiles/weather_data.o] Error 1
   enableParallelBuilding = false;
 
-  meta = common.meta // {
-    maintainers = with stdenv.lib.maintainers; [ rardiol ];
+  meta = with stdenv.lib.maintainers; common.meta // {
+    maintainers = common.meta.maintainers ++ [ rardiol ];
   };
 })
