From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] librealsense: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:32:51 +0000
Message-ID: <607759.patch.98400659f41b@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/98400659f41b2050625454bc73668b1b98f2aabe
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librealsense/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librealsense/package.nix b/pkgs/by-name/li/librealsense/package.nix
index 33d62a7e5008..9ca500d9b15e 100644
--- a/pkgs/by-name/li/librealsense/package.nix
+++ b/pkgs/by-name/li/librealsense/package.nix
@@ -191,10 +191,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-    cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "realsense2" ];
-      package = finalAttrs.finalPackage;
-    };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
   };
 
   meta = {
@@ -207,6 +204,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       pbsds
     ];
     pkgConfigModules = [ "realsense2" ];
+    cmakeConfigModules = [ "realsense2" ];
     platforms = lib.platforms.unix;
     mainProgram = if enableGUI then "realsense-viewer" else "rs-enumerate-devices";
   };
