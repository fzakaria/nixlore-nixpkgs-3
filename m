From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/54] libweaver: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:23 +0000
Message-ID: <607221.patch.dfb136615905@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/dfb1366159059ec3608e8c858caa9ecb2c44fba6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134423.65uam_oss4NSj2KClW8HVb_yP7bxX-DS4ZLBrjgpblA@z>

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
