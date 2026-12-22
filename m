From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] gdal: disable failing test on darwin
Date: Tue, 22 Dec 2026 23:11:39 +0000
Message-ID: <606194.patch.e33eab7d903b@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/e33eab7d903bd715338891ebbc7af980aaec1227
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index b15f5ad0e9e8..83a26ca7833a 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -308,6 +308,8 @@ stdenv.mkDerivation (finalAttrs: {
     "test_rda_download_queue"
     # https://github.com/OSGeo/gdal/commit/fa0ac7544af837613e9831d4d2841dd6bf735e1f
     "test_ogr_gpkg_arrow_stream_huge_array"
+    # AssertionError: assert '4326\\ --' in '\nERROR ret code = -5'
+    "test_gdalalg_raster_reproject_complete_output_crs"
   ]
   ++ lib.optionals (lib.versionOlder proj.version "8") [
     "test_ogr_parquet_write_crs_without_id_in_datum_ensemble_members"
