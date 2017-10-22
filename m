From: "Guillaume Bouchard" <guillaum.bouchard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alembic: clean buildInputs to nativeBuildInputs
Date: Sun, 22 Oct 2017 10:00:19 +0000
Message-ID: <30682.patch.26ecac774af1@nixpkgs.nixlore.dev>
In-Reply-To: <30682@nixpkgs.nixlore.dev>
References: <30682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682/commits/26ecac774af156c1a9fc93cc071c784776d3f222
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/alembic/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
index 4ab09f5bb1d5..f59759a758c8 100644
--- a/pkgs/development/libraries/alembic/default.nix
+++ b/pkgs/development/libraries/alembic/default.nix
@@ -14,7 +14,8 @@ stdenv.mkDerivation rec
 
   outputs = [ "bin" "dev" "out" "lib" ];
 
-  buildInputs = [ unzip cmake openexr hdf5 ];
+  nativeBuildInputs = [ unzip cmake ];
+  buildInputs = [ openexr hdf5 ];
 
   sourceRoot = "${name}-src";
 
