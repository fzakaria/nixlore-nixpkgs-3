From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/54] spfft: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:40 +0000
Message-ID: <607221.patch.a2016f9599f5@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/a2016f9599f5a2e2f95f9eb6e1ae6501af2e6783
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134440.5aSigWf3-DxE7iK_U3yY9_bB6D7hMzF36YiBHAR217Q@z>

---
 pkgs/by-name/sp/spfft/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spfft/package.nix b/pkgs/by-name/sp/spfft/package.nix
index 1378f522bca6..3bba1e0e1f4f 100644
--- a/pkgs/by-name/sp/spfft/package.nix
+++ b/pkgs/by-name/sp/spfft/package.nix
@@ -96,10 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-    cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "SpFFT" ];
-      package = finalAttrs.finalPackage;
-    };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
   };
 
   meta = {
@@ -109,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sheepforce ];
     pkgConfigModules = [ "SpFFT" ];
+    cmakeConfigModules = [ "SpFFT" ];
     platforms = lib.platforms.linux;
   };
 })
