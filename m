From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] mpv-unwrapped: use meta.pkgConfigModules
Date: Sat, 26 Dec 2026 20:32:59 +0000
Message-ID: <607759.patch.6ca0e17a2c4b@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/6ca0e17a2c4b3b58c388141a90e5e5c1afc3e85d
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 3f1a1a0074e7..84ffec1711fe 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -302,7 +302,6 @@ stdenv.mkDerivation (finalAttrs: {
 
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
-        moduleNames = [ "mpv" ];
       };
     };
   };
@@ -326,5 +325,6 @@ stdenv.mkDerivation (finalAttrs: {
       SchweGELBin
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "mpv" ];
   };
 })
