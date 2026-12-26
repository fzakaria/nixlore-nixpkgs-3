From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] libvmaf: use meta.pkgConfigModules
Date: Sat, 26 Dec 2026 20:32:53 +0000
Message-ID: <607759.patch.8833631cdd11@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/8833631cdd11b900865e47ed792034adb7f0cba4
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmaf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
index 622cb415a2bf..c7e945caf3ad 100644
--- a/pkgs/by-name/li/libvmaf/package.nix
+++ b/pkgs/by-name/li/libvmaf/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     };
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "libvmaf" ];
     };
   };
 
@@ -70,5 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.cfsmp3 ];
     mainProgram = "vmaf";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libvmaf" ];
   };
 })
