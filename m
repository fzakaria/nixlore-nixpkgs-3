From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] cgal: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:32:39 +0000
Message-ID: <607759.patch.d88f9e002c48@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/d88f9e002c48975d0771ab37653ca7b484a5e94a
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
