From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add dconf to GIO_EXTRA_MODULES so ibus-setup doesn't use the memory backend.
Date: Fri, 07 Feb 2014 23:46:16 +0000
Message-ID: <1703.patch.f7e47552bfc0@nixpkgs.nixlore.dev>
In-Reply-To: <1703@nixpkgs.nixlore.dev>
References: <1703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1703/commits/f7e47552bfc04e9e39b4746d220429fecd17c1ed
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ibus/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ibus/default.nix b/pkgs/development/libraries/ibus/default.nix
index 16f7db941b67..75eb1b4134c0 100644
--- a/pkgs/development/libraries/ibus/default.nix
+++ b/pkgs/development/libraries/ibus/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "1v4a9xv2k26g6ggk4282ynfvh68j2r5hg1cdpvnryfa8c2pkdaq2";
   };
 
-  configureFlags = "--enable-dconf --disable-memconf --enable-ui --enable-python-library";
+  configureFlags = "--disable-gconf --enable-dconf --disable-memconf --enable-ui --enable-python-library";
 
   buildInputs = [
     makeWrapper python gnome3.glib wayland
@@ -26,7 +26,8 @@ stdenv.mkDerivation rec {
       wrapProgram "$f" --prefix XDG_DATA_DIRS : "$out/share" \
                        --prefix PYTHONPATH : "$(toPythonPath ${pygobject3})" \
                        --prefix LD_LIBRARY_PATH : "${gnome3.gtk3}/lib:${atk}/lib:$out/lib" \
-                       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0"
+                       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
+                       --prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules"
     done
   '';
 
