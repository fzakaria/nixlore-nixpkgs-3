From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/54] hypre: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:11 +0000
Message-ID: <607221.patch.581cb3ad2208@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/581cb3ad22081a63d51d50809d61f9eaeafb14ed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134411.9Wnx3wkqnecVd1IdZItGottaKrkQ0mtUfk9nRY-8-fA@z>

---
 pkgs/by-name/hy/hypre/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
index 34cc564db103..b65f762a0878 100644
--- a/pkgs/by-name/hy/hypre/package.nix
+++ b/pkgs/by-name/hy/hypre/package.nix
@@ -95,7 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "HYPRE" ];
         package = finalAttrs.finalPackage;
       };
       ilp64 = hypre.override { isILP64 = true; };
@@ -116,5 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
       mkez
       qbisi
     ];
+    cmakeConfigModules = [ "HYPRE" ];
   };
 })
