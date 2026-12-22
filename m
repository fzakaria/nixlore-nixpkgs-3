From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] dolfinx: add pkg-config test
Date: Tue, 22 Dec 2026 14:24:27 +0000
Message-ID: <605994.patch.bd4222cea39b@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/bd4222cea39b6cc61c348feca97acd4482044408
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142427.GHlWX-DbPR8MV1nlDTjIQeNpmZHww21zDnSzitgYUeA@z>

---
 pkgs/by-name/do/dolfinx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 2f5ee6c2d1f0..46c6550228c2 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -13,6 +13,7 @@
   adios2,
   python3Packages,
   catch2_3,
+  testers,
   withParmetis ? false,
 }:
 let
@@ -76,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
     unittests = stdenv.mkDerivation {
       pname = "${finalAttrs.pname}-unittests";
       inherit (finalAttrs) version src;
@@ -109,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl3Plus
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "dolfinx" ];
     maintainers = with lib.maintainers; [ qbisi ];
   };
 })
