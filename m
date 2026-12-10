From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] loupe: 51.0 -> 51.2
Date: Thu, 10 Dec 2026 21:53:19 +0000
Message-ID: <600515.patch.7f22c8ddc912@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/7f22c8ddc91279289ef5daf1cfd67e0347450451
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215319.2ZhC4Pl5rLX_MJWo2cJS7t8sX5pLJO4efrjgXax4C54@z>

https://gitlab.gnome.org/GNOME/loupe/-/compare/51.0...51.2
---
 pkgs/by-name/lo/loupe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/loupe/package.nix b/pkgs/by-name/lo/loupe/package.nix
index 0c3afe5afdf7..23d4112f1e65 100644
--- a/pkgs/by-name/lo/loupe/package.nix
+++ b/pkgs/by-name/lo/loupe/package.nix
@@ -24,16 +24,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "loupe";
-  version = "51.0";
+  version = "51.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/loupe/${lib.versions.major finalAttrs.version}/loupe-${finalAttrs.version}.tar.xz";
-    hash = "sha256-E/qZkFZe+ReQL3d8/OCRq2CtuKEUqfbMonTfxcCq5mE=";
+    hash = "sha256-ZK4fmzgSJ+raOctlnt8pZW/35CNIgjORZ4/MAc2sAbg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-rq89XiQdOTVLTxrt8PhDC8LdXCaELIDHiwJu+teu6bY=";
+    hash = "sha256-MwWA3qdkGTPT0A5HBFgITwV+vFcAipYduki8tf2+XWg=";
   };
 
   postPatch = ''
