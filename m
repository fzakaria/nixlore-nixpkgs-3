From: "Guillaume Bouchard" <guillaum.bouchard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alembic: use hdf5-threadsafe
Date: Sun, 22 Oct 2017 10:00:20 +0000
Message-ID: <30682.patch.2e4c22ba4cbf@nixpkgs.nixlore.dev>
In-Reply-To: <30682@nixpkgs.nixlore.dev>
References: <30682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682/commits/2e4c22ba4cbf7bd67b0bbf57b1aa248f433b686a
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/alembic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
index f59759a758c8..bd8c3702e293 100644
--- a/pkgs/development/libraries/alembic/default.nix
+++ b/pkgs/development/libraries/alembic/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, unzip, cmake, openexr, hdf5 }:
+{ stdenv, fetchFromGitHub, unzip, cmake, openexr, hdf5-threadsafe }:
 
 stdenv.mkDerivation rec
 {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec
   outputs = [ "bin" "dev" "out" "lib" ];
 
   nativeBuildInputs = [ unzip cmake ];
-  buildInputs = [ openexr hdf5 ];
+  buildInputs = [ openexr hdf5-threadsafe ];
 
   sourceRoot = "${name}-src";
 
