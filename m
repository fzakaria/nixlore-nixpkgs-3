From: "Paho Lurie-Gregg" <paho@paholg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] clean up xflux
Date: Wed, 28 Jan 2015 07:43:07 +0000
Message-ID: <6017.patch.a96bddd52a67@nixpkgs.nixlore.dev>
In-Reply-To: <6017@nixpkgs.nixlore.dev>
References: <6017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6017/commits/a96bddd52a67877ccc37246a0c1b6fdec48a8f2d
X-GitHub-Login: paholg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xflux/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/xflux/default.nix b/pkgs/tools/misc/xflux/default.nix
index 3c799e912dcd..c08947fc1077 100644
--- a/pkgs/tools/misc/xflux/default.nix
+++ b/pkgs/tools/misc/xflux/default.nix
@@ -14,7 +14,6 @@ stdenv.mkDerivation {
     libXrandr
   ];
 
-  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
   unpackPhase = ''
     unpackFile $src;
   '';
@@ -22,7 +21,7 @@ stdenv.mkDerivation {
     mkdir -p "$out/bin"
     cp  xflux "$out/bin"
   '';
-  fixupPhase = ''
+  postFixup = ''
     patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath "$libPath" "$out/bin/xflux"
   '';
   meta = {
