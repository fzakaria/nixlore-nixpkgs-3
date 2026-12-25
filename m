From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/54] librealsense: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:19 +0000
Message-ID: <607221.patch.147a97425d6e@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/147a97425d6e7a4e96df98f801fbe87e62f5aab1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134419.kZRnF1HUvEpeZ13OoePNG35qCl1u30Yv9tFlagEuvQQ@z>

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
