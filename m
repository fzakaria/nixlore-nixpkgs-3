From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/54] hypre: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:11 +0000
Message-ID: <607221.patch.bba483c5e7fd@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/bba483c5e7fd1f5eea37907c30b9e50d6ba4a530
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134411.f5Ar5-bsYWoZZpAows-w6CQ4I4arHgSQ6kDikCXy_cw@z>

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
