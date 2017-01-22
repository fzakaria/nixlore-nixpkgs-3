From: "Jean-Pierre PRUNARET" <jean-pierre+git@prunetwork.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgis: enableParallelBuilding
Date: Sun, 22 Jan 2017 16:26:43 +0000
Message-ID: <22033.patch.632934862b61@nixpkgs.nixlore.dev>
In-Reply-To: <22033@nixpkgs.nixlore.dev>
References: <22033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22033/commits/632934862b61ed9bd761a14fc2633d1281e8652f
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index d32aaba8468c..a4d0d21ef40d 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -14,8 +14,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake makeWrapper ];
 
-  # fatal error: ui_qgsdelimitedtextsourceselectbase.h: No such file or directory
-  #enableParallelBuilding = true;
+  enableParallelBuilding = true;
 
   # To handle the lack of 'local' RPATH; required, as they call one of
   # their built binaries requiring their libs, in the build process.
