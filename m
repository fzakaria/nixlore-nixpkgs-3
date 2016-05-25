From: "Yacine Hmito" <yacine.hmito@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idris-modules: Keep existing idris-libs and ln -f
Date: Wed, 25 May 2016 19:04:23 +0000
Message-ID: <15706.patch.ac5aced57f54@nixpkgs.nixlore.dev>
In-Reply-To: <15706@nixpkgs.nixlore.dev>
References: <15706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15706/commits/ac5aced57f54fd58deed23e312784e427112dd31
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was impractical to develop idris packages using nix because, each time you
spawned a nix-shell, build-idris-package would attempt to recreate the
idris-libs folder containing symlinks to dependencies. It now uses the
existing folder if there is one and forces the symbolic links.
---
 pkgs/development/idris-modules/build-idris-package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index a00f5e74b845..259f55b6b1ff 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -4,12 +4,12 @@
 #       name and src.
 { stdenv, idris, gmp }: args: stdenv.mkDerivation ({
   preHook = ''
-    mkdir idris-libs
+    mkdir -p idris-libs
     export IDRIS_LIBRARY_PATH=$PWD/idris-libs
 
     addIdrisLibs () {
       if [ -d $1/lib/${idris.name} ]; then
-        ln -sv $1/lib/${idris.name}/* $IDRIS_LIBRARY_PATH
+        ln -svf $1/lib/${idris.name}/* $IDRIS_LIBRARY_PATH
       fi
     }
 
