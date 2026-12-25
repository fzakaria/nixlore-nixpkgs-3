From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/54] libdjinterop: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:14 +0000
Message-ID: <607221.patch.6ec58d7a8e9b@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/6ec58d7a8e9b411d5cd1857140a9ee66575982a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134414.slKWY_AayuLU6Ds32qX6He9hJHkdZEdED9cRMrkgpL4@z>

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
