From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/54] lz4: use meta.{pkg,cmake}ConfigModules, add test
Date: Fri, 25 Dec 2026 13:44:24 +0000
Message-ID: <607221.patch.1b56fa705c0c@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/1b56fa705c0c3a6ffc94855081a5845cea4d3369
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134424.scQ_ArR2iOS8sqQX8pBnuUWyMarCfCxnxiMVVlb-cUk@z>

---
 pkgs/by-name/lz/lz4/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lz/lz4/package.nix b/pkgs/by-name/lz/lz4/package.nix
index cd80e9302417..d026cfed3c5b 100644
--- a/pkgs/by-name/lz/lz4/package.nix
+++ b/pkgs/by-name/lz/lz4/package.nix
@@ -50,7 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     };
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "liblz4" ];
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
     };
   };
 
@@ -74,5 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "lz4";
     maintainers = [ lib.maintainers.tobim ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "lz4_project" finalAttrs.version;
+    pkgConfigModules = [ "liblz4" ];
+    cmakeConfigModules = [ "lz4" ];
   };
 })
