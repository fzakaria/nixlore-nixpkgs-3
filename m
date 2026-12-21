From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] spatialite-tools: modernize
Date: Mon, 21 Dec 2026 07:47:50 +0000
Message-ID: <605373.patch.b01f8cd4309a@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/b01f8cd4309a75b4ab329c39b7fa49d24d5d9a4e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sp/spatialite-tools/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spatialite-tools/package.nix b/pkgs/by-name/sp/spatialite-tools/package.nix
index 69c17dbd0e6c..639bff3fff64 100644
--- a/pkgs/by-name/sp/spatialite-tools/package.nix
+++ b/pkgs/by-name/sp/spatialite-tools/package.nix
@@ -18,12 +18,15 @@
   spatialite-tools,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "spatialite-tools";
   version = "5.1.0a";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://www.gaia-gis.it/gaia-sins/spatialite-tools-sources/spatialite-tools-${version}.tar.gz";
+    url = "https://www.gaia-gis.it/gaia-sins/spatialite-tools-sources/spatialite-tools-${finalAttrs.version}.tar.gz";
     hash = "sha256-EZ40dY6AiM27Q+2BtKbq6ojHZLC32hkAGlUUslRVAc4=";
   };
 
@@ -72,4 +75,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.geospatial ];
     mainProgram = "spatialite_tool";
   };
-}
+})
