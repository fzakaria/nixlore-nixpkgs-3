From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/54] libopus: use meta.pkgConfigModules
Date: Fri, 25 Dec 2026 13:44:18 +0000
Message-ID: <607221.patch.b342b336c30f@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/b342b336c30f0e6b64508497c4f5bdd12b0cd79e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134418.gQ0VnPiegyhXqbR9aW-Xi9NH3It9knpS3zwUeAkI6RU@z>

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
