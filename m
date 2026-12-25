From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/54] scotch: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:38 +0000
Message-ID: <607221.patch.a786c250f9ed@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/a786c250f9edec65dcd17e6841ae3f8b4c587c4b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134438.ad9t1Jd-ivB93DfWpYu6H6auiA_ZWnjmURBF0rx0ZjU@z>

---
 pkgs/by-name/sc/scotch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index f43b6e8319ba..86ae29ea25a3 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -79,7 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "SCOTCH" ];
         package = finalAttrs.finalPackage;
       };
       musl = pkgsMusl.scotch or null;
@@ -100,5 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
       bzizou
       qbisi
     ];
+    cmakeConfigModules = [ "SCOTCH" ];
   };
 })
