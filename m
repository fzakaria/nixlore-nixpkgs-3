From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/54] cgal: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:07 +0000
Message-ID: <607221.patch.966b2a3f5e6f@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/966b2a3f5e6f09d2f02fd7bce1a87a3eada7d8e7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134407.HW6BShWRxolPpiE95sOxxmaG4BQ9sgrzZUse3Bzo9Ps@z>

---
 pkgs/by-name/cg/cgal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgal/package.nix b/pkgs/by-name/cg/cgal/package.nix
index 2ec38552fc62..522a0a96b71c 100644
--- a/pkgs/by-name/cg/cgal/package.nix
+++ b/pkgs/by-name/cg/cgal/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "CGAL" ];
         package = finalAttrs.finalPackage;
       };
     };
@@ -59,5 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
       raskin
       ylannl
     ];
+    cmakeConfigModules = [ "CGAL" ];
   };
 })
