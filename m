From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] top-level: `top-level/stdenv.nix` no longer needs `pkg` argument
Date: Wed, 02 Nov 2016 21:45:00 +0000
Message-ID: <20108.patch.ea7bf0226825@nixpkgs.nixlore.dev>
In-Reply-To: <20108@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108/commits/ea7bf0226825e21555eda1fd57d93762b376188d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 2 +-
 pkgs/top-level/stdenv.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 73fe58ca7f34..831b1db0cea3 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -84,7 +84,7 @@ let
 
   stdenvDefault = self: super:
     import ./stdenv.nix {
-      inherit system bootStdenv crossSystem config platform lib nixpkgsFun pkgs;
+      inherit system bootStdenv crossSystem config platform lib nixpkgsFun;
     };
 
   allPackages = self: super:
diff --git a/pkgs/top-level/stdenv.nix b/pkgs/top-level/stdenv.nix
index 20f201869594..d5d9288907f7 100644
--- a/pkgs/top-level/stdenv.nix
+++ b/pkgs/top-level/stdenv.nix
@@ -1,4 +1,4 @@
-{ system, bootStdenv, crossSystem, config, platform, lib, nixpkgsFun, pkgs }:
+{ system, bootStdenv, crossSystem, config, platform, lib, nixpkgsFun }:
 
 rec {
   allStdenvs = import ../stdenv {
