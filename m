From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/54] cgns: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:08 +0000
Message-ID: <607221.patch.15a5138e2a42@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/15a5138e2a42a01ec47aefe0df920d00ce496f5e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134408.CjrPgTgbDF34kwXNQ6CihIgFeScLLcQu13p7UElhqzo@z>

---
 pkgs/by-name/cg/cgns/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgns/package.nix b/pkgs/by-name/cg/cgns/package.nix
index 2de3a487d504..46a888af5351 100644
--- a/pkgs/by-name/cg/cgns/package.nix
+++ b/pkgs/by-name/cg/cgns/package.nix
@@ -70,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests.cmake-config = testers.hasCmakeConfigModules {
-    moduleNames = [ "cgns" ];
     package = finalAttrs.finalPackage;
   };
 
@@ -82,5 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qbisi ];
+    cmakeConfigModules = [ "cgns" ];
   };
 })
