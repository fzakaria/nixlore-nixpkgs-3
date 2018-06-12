From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] SDL2: do not patchelf libSDL2.so twice
Date: Tue, 12 Jun 2018 21:22:35 +0000
Message-ID: <41902.patch.3db4ce91d04d@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902/commits/3db4ce91d04d03f9add52b4e97c07a1666d58d7f
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two symlinks pointing to the same library, libSDL2.so and
libSDL2-2.0.so.0.  patchelf should run on non-symlinks instead.
---
 pkgs/development/libraries/SDL2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 01fdc2a087ef..990daf19685d 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
   # from above in this way. This is pretty weird.
   postFixup = optionalString (stdenv.hostPlatform.extensions.sharedLibrary == ".so") ''
     for lib in $out/lib/*.so* ; do
-      if [[ -L "$lib" ]]; then
+      if ! [[ -L "$lib" ]]; then
         patchelf --set-rpath "$(patchelf --print-rpath $lib):${lib.makeLibraryPath propagatedBuildInputs}" "$lib"
       fi
     done
