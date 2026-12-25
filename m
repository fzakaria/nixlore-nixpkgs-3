From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/54] ale: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:04 +0000
Message-ID: <607221.patch.c1fa9703eab3@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/c1fa9703eab353b85ee542efdbaf809d71974221
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134404.DKdxHRL_gcV3FIsnK2WRfPnXnQ67VDtrXV4J5avUvSE@z>

---
 pkgs/by-name/al/ale/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/ale/package.nix b/pkgs/by-name/al/ale/package.nix
index fa171c5b559c..4acf0a5003dd 100644
--- a/pkgs/by-name/al/ale/package.nix
+++ b/pkgs/by-name/al/ale/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "ale" ];
       package = finalAttrs.finalPackage;
     };
     updateScript = nix-update-script { };
@@ -69,5 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.cc0;
     maintainers = with lib.maintainers; [ arunoruto ];
     platforms = lib.platforms.unix;
+    cmakeConfigModules = [ "ale" ];
   };
 })
