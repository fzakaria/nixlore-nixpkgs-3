From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] libdjinterop: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:32:46 +0000
Message-ID: <607759.patch.1c6b4b3ac217@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/1c6b4b3ac217a49d6afc80ac83b51bc68dee4109
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdjinterop/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libdjinterop/package.nix b/pkgs/by-name/li/libdjinterop/package.nix
index 13d76010086d..034cf54a7bf3 100644
--- a/pkgs/by-name/li/libdjinterop/package.nix
+++ b/pkgs/by-name/li/libdjinterop/package.nix
@@ -73,10 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   passthru.tests = {
-    cmake-config = testers.hasCmakeConfigModules {
-      package = finalAttrs.finalPackage;
-      moduleNames = [ "DjInterop" ];
-    };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
     pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
   };
 
@@ -87,5 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ benley ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "djinterop" ];
+    cmakeConfigModules = [ "DjInterop" ];
   };
 })
