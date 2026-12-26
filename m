From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] libweaver: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:32:55 +0000
Message-ID: <607759.patch.68f8f20ee099@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/68f8f20ee099458065f63635122abbfd55c1210d
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libweaver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libweaver/package.nix b/pkgs/by-name/li/libweaver/package.nix
index 575cbf400b18..e0022ca0eda3 100644
--- a/pkgs/by-name/li/libweaver/package.nix
+++ b/pkgs/by-name/li/libweaver/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
     tests.cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "libweaver" ];
     };
   };
 
@@ -45,5 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [
       lib.maintainers.RossSmyth
     ];
+    cmakeConfigModules = [ "libweaver" ];
   };
 })
