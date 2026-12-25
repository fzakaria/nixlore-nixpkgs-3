From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/53] libwbxml: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:22 +0000
Message-ID: <607221.patch.c18b4b987288@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/c18b4b987288ccbf09eeeff7e5eaa560887e2a46
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwbxml/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libwbxml/package.nix b/pkgs/by-name/li/libwbxml/package.nix
index bd4b03479ad4..87deb850f4d4 100644
--- a/pkgs/by-name/li/libwbxml/package.nix
+++ b/pkgs/by-name/li/libwbxml/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
     };
     cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "libwbxml2" ];
       package = finalAttrs.finalPackage;
     };
   };
@@ -51,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ mh ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "libwbxml2" ];
+    cmakeConfigModules = [ "libwbxml2" ];
     license = lib.licenses.lgpl21Plus;
   };
 })
