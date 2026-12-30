From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] libthai: drop unused installManPage
Date: Wed, 30 Dec 2026 12:30:14 +0000
Message-ID: <609411.patch.cf07c794a319@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/cf07c794a31931d6c87bf56f015d216d15615ba7
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/li/libthai/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libthai/package.nix b/pkgs/by-name/li/libthai/package.nix
index 346720d68a5c..1aabb9b2277d 100644
--- a/pkgs/by-name/li/libthai/package.nix
+++ b/pkgs/by-name/li/libthai/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  installShellFiles,
   pkg-config,
   libdatrie,
   testers,
@@ -25,17 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    installShellFiles
     (lib.getBin libdatrie)
     pkg-config
   ];
 
   buildInputs = [ libdatrie ];
 
-  postInstall = ''
-    installManPage man/man3/*.3
-  '';
-
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   __structuredAttrs = true;
