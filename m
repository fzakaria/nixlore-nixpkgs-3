From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/54] jwt-cpp: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:12 +0000
Message-ID: <607221.patch.50157026644a@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/50157026644accc4e229556d4250560dd3838bc1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134412.weiKincD7jwt_5-lY0dJjMTfq8FdBVQEpvJ-BAlc8jw@z>

---
 pkgs/by-name/jw/jwt-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jw/jwt-cpp/package.nix b/pkgs/by-name/jw/jwt-cpp/package.nix
index 1214d56c7ccb..7ff634c52b48 100644
--- a/pkgs/by-name/jw/jwt-cpp/package.nix
+++ b/pkgs/by-name/jw/jwt-cpp/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests.cmake-config = testers.hasCmakeConfigModules {
-    moduleNames = [ "jwt-cpp" ];
     package = finalAttrs.finalPackage;
   };
 
@@ -47,5 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     platforms = lib.platforms.unix;
+    cmakeConfigModules = [ "jwt-cpp" ];
   };
 })
