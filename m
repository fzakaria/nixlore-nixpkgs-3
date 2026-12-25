From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/53] openimagedenoise: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:32 +0000
Message-ID: <607221.patch.58453eb8089c@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/58453eb8089c363e57af100e7d9fc6f2cf72e287
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimagedenoise/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openimagedenoise/package.nix b/pkgs/by-name/op/openimagedenoise/package.nix
index 3bc65519c959..09367bacc328 100644
--- a/pkgs/by-name/op/openimagedenoise/package.nix
+++ b/pkgs/by-name/op/openimagedenoise/package.nix
@@ -59,10 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "TBB_ROOT" "${onetbb}")
   ];
 
-  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
-    moduleNames = [ "OpenImageDenoise" ];
-    package = finalAttrs.finalPackage;
-  };
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
 
   meta = {
     homepage = "https://www.openimagedenoise.org";
@@ -71,5 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.leshainc ];
     platforms = lib.platforms.unix;
     changelog = "https://github.com/RenderKit/oidn/blob/v${finalAttrs.version}/CHANGELOG.md";
+    cmakeConfigModules = [ "OpenImageDenoise" ];
   };
 })
