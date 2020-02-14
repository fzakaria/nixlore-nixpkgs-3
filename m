From: "brano543" <brano.masar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gdal: correct indentation in preConfigure
Date: Fri, 14 Feb 2020 17:37:38 +0000
Message-ID: <80127.patch.78b6642e5d5c@nixpkgs.nixlore.dev>
In-Reply-To: <80127@nixpkgs.nixlore.dev>
References: <80127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80127/commits/78b6642e5d5c1ebd5d07b3a5905828ac80f7f9e0
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 085c23c49cf4..1734ee9ce589 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
   # - teach gdal that libdf is the legacy name for libhdf
   preConfigure = ''
     substituteInPlace configure \
-    --replace "-lmfhdf -ldf" "-lmfhdf -lhdf"
+      --replace "-lmfhdf -ldf" "-lmfhdf -lhdf"
   '';
 
   preBuild = ''
