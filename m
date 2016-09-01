From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django: have gis extensions only on linux
Date: Thu, 01 Sep 2016 17:16:16 +0000
Message-ID: <18198.patch.fa85a3708157@nixpkgs.nixlore.dev>
In-Reply-To: <18198@nixpkgs.nixlore.dev>
References: <18198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18198/commits/fa85a3708157f75882416709b610b7afa930139d
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/18194
---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4dbdd70a927..67ce0d52d0e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9177,13 +9177,14 @@ in modules // {
       sha256 = "01bh5yra6zyxcpqacahbwfbn0y4ivw07j2jsw3crvmjzivb6if26";
     };
 
-    patches = [
+    # Gdal is marked as only supported for linux platform. This makes
+    # django build without its support on support on other platforms.
+    patches = optional stdenv.isLinux
       (pkgs.substituteAll {
         src = ../development/python-modules/django/1.10-gis-libs.template.patch;
         geos = pkgs.geos;
         gdal = self.gdal;
-      })
-    ];
+      });
 
     # patch only $out/bin to avoid problems with starter templates (see #3134)
     postFixup = ''
