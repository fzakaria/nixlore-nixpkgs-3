From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix: add a fromGit argument so it can be overridden
Date: Wed, 18 Apr 2018 00:40:58 +0000
Message-ID: <39093.patch.c07d5faec934@nixpkgs.nixlore.dev>
In-Reply-To: <39093@nixpkgs.nixlore.dev>
References: <39093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39093/commits/c07d5faec93424bd1369e63690a6f68958837254
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no other way to override this attribute: override doesn't work
since it's not an argument of a callPackage call, and
overrideAttrs/overrideDerivation come in too late to change
things. Therefore, since nixUnstable is commented out, this change is
the only way to use fromGit and build from an unreleased git tag.
---
 pkgs/tools/package-management/nix/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index a2c30318072d..74c37c90e210 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -6,13 +6,14 @@
 , storeDir ? "/nix/store"
 , stateDir ? "/nix/var"
 , confDir ? "/etc"
+, fromGit ? false
 }:
 
 let
 
   sh = busybox-sandbox-shell;
 
-  common = { name, suffix ? "", src, fromGit ? false }: stdenv.mkDerivation rec {
+  common = { name, suffix ? "", src, fromGit ? fromGit }: stdenv.mkDerivation rec {
     inherit name src;
     version = lib.getVersion name;
 
