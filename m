From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SDL2: limit postFixup to the platforms supported by patchelf
Date: Tue, 12 Jun 2018 21:22:34 +0000
Message-ID: <41902.patch.8d5570a04163@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902/commits/8d5570a04163549bc266f58d62d612bd7f7c8b8b
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents future rebuilds on Darwin if this Linux-only postFixup changes.
---
 pkgs/development/libraries/SDL2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 5e01a83b7c0c..01fdc2a087ef 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
   # You can grep SDL sources with `grep -rE 'SDL_(NAME|.*_SYM)'` to
   # confirm that they actually use most of the `propagatedBuildInputs`
   # from above in this way. This is pretty weird.
-  postFixup = ''
+  postFixup = optionalString (stdenv.hostPlatform.extensions.sharedLibrary == ".so") ''
     for lib in $out/lib/*.so* ; do
       if [[ -L "$lib" ]]; then
         patchelf --set-rpath "$(patchelf --print-rpath $lib):${lib.makeLibraryPath propagatedBuildInputs}" "$lib"
