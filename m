From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] libopus: use meta.pkgConfigModules
Date: Sat, 26 Dec 2026 20:32:50 +0000
Message-ID: <607759.patch.60ae9e8380e8@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/60ae9e8380e870adda7a15c54457708af58216be
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopus/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libopus/package.nix b/pkgs/by-name/li/libopus/package.nix
index 2f96cb8ca9da..2566d6dca935 100644
--- a/pkgs/by-name/li/libopus/package.nix
+++ b/pkgs/by-name/li/libopus/package.nix
@@ -85,10 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       inherit ffmpeg-headless;
 
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-        moduleNames = [ "opus" ];
-      };
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
     };
   };
 
@@ -102,5 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
       getchoo
       jopejoe1
     ];
+    pkgConfigModules = [ "opus" ];
   };
 })
