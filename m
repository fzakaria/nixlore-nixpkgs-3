From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: refactor: switch to lib.makeExtensible
Date: Sat, 24 Jun 2017 10:45:54 +0000
Message-ID: <26811.patch.de0e9e7a86c2@nixpkgs.nixlore.dev>
In-Reply-To: <26811@nixpkgs.nixlore.dev>
References: <26811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26811/commits/de0e9e7a86c2603d0f978b0a6e51040a3adf01ea
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use standardized implementation of attribute set extensibility mechanism
instead of manually re-implementing it.

Suggested by @cstrahan at https://github.com/NixOS/nixpkgs/pull/26668.
---
 pkgs/development/beam-modules/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 0db695befe6d..d1a2a785a9c9 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, pkgs, erlang, overrides ? (self: super: {}) }:
+{ stdenv, pkgs, erlang }:
 
 let
-  inherit (stdenv.lib) fix' extends getVersion versionAtLeast;
+  inherit (stdenv.lib) getVersion versionAtLeast makeExtensible;
 
   lib = pkgs.callPackage ./lib.nix {};
 
@@ -50,4 +50,4 @@ let
         cuter = callPackage ../tools/erlang/cuter {};
         relxExe = callPackage ../tools/erlang/relx-exe {};
       };
-in fix' (extends overrides packages)
+in makeExtensible packages
