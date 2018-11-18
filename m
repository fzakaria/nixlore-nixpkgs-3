From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] Fix inclusion of sources
Date: Sun, 18 Nov 2018 14:45:55 +0000
Message-ID: <50596.patch.cb42643b9597@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596/commits/cb42643b9597e54f2e9018252a362b46cf9740f1
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/compose-android-packages.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index d90ddfcadec3..9125d3140e22 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -108,12 +108,12 @@ rec {
     }
   ) platformVersions;
 
-  sources = stdenv.lib.optional includeSources (map (version:
+  sources = map (version:
     deployAndroidPackage {
       inherit os;
       package = packages.sources."${version}";
     }
-  ) platformVersions);
+  ) platformVersions;
 
   system-images = stdenv.lib.flatten (map (apiVersion:
     map (type:
