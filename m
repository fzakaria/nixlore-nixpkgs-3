From: "o1lo01ol1o" <tim.pierson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] add flag for depreciated proj api
Date: Fri, 14 Jun 2019 17:46:03 +0000
Message-ID: <63134.patch.10b04a6b1e54@nixpkgs.nixlore.dev>
In-Reply-To: <63134@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134/commits/10b04a6b1e54dcbf441e2d7f7e4326e7fb551e5c
X-GitHub-Login: o1lo01ol1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libspatialite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
index 8e7b539527e1..df8134ef9e00 100644
--- a/pkgs/development/libraries/libspatialite/default.nix
+++ b/pkgs/development/libraries/libspatialite/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  CFLAGS = "-DACCEPT_USE_OF_DEPRECATED_PROJ_API_H=1";
+
   postInstall = "" + optionalString stdenv.isDarwin ''
     ln -s $out/lib/mod_spatialite.{so,dylib}
   '';
