From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.scummvm: 0-unstable-2026-10-22 -> 0-unstable-2026-12-09
Date: Fri, 18 Dec 2026 05:06:14 +0000
Message-ID: <604065.patch.8bcfc5604f1c@nixpkgs.nixlore.dev>
In-Reply-To: <604065@nixpkgs.nixlore.dev>
References: <604065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604065/commits/8bcfc5604f1c709304f4d8ca35623c8a633ff006
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/scummvm.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/scummvm.nix b/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
index 09b72208607f..94607f73cb4b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
@@ -15,7 +15,7 @@
 }:
 let
   # NOTE: these are kept in sync with upstream by the updateScript below
-  # https://github.com/libretro/scummvm/blob/e0ddc60bfabb1efdf1e135006c8914ca59d0596c/backends/platform/libretro/dependencies.mk#L8-L14
+  # https://github.com/libretro/scummvm/blob/9ca99835452ed8a1c2ef22d6e30a4795e5417877/backends/platform/libretro/dependencies.mk#L8-L14
   libretro-common-src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-common";
@@ -26,19 +26,19 @@ let
   libretro-deps-src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-deps";
-    rev = "bab7d258c451c0e7cba4b6a79f1b062c13efff38";
-    hash = "sha256-7qSTjtOHjJ3Ew0obZxZ8JY2v0kjgu0bg+x2DiCViwM8=";
+    rev = "e639e0c26fdbbacd7a9ab70a831c4def406a4e3e";
+    hash = "sha256-gp83Sz6Ruleu284YsJqYUgHHUSdkRyFELlfm3sGrvcg=";
   };
 in
 mkLibretroCore {
   core = "scummvm";
-  version = "0-unstable-2026-10-22";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "scummvm";
-    rev = "e0ddc60bfabb1efdf1e135006c8914ca59d0596c";
-    hash = "sha256-K3p8BQ8FVjN71T+R6UK8o9Lhkr3RNpol4T9+3C+Kmdo=";
+    rev = "9ca99835452ed8a1c2ef22d6e30a4795e5417877";
+    hash = "sha256-Y1sWWaKy7vZztjlOqBg6FrQrwWwgdt4DiKAqaUGwwzY=";
   };
 
   extraBuildInputs = [
