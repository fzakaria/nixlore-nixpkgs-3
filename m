From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] Revert "ruby: workaround __toString issue with toJSON"
Date: Sun, 27 Oct 2019 10:48:40 +0000
Message-ID: <72074.patch.df715ebb4337@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/df715ebb4337ee17790256c087d9f27fd4a2869e
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ceb5346aaefbd86ff9cabd657c947eed735326c7.

Fixed in nix
---
 pkgs/development/interpreters/ruby/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index b68f17c604f1..8ddd19bb40cc 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -25,7 +25,6 @@ let
 
   generic = { version, sha256 }: let
     ver = version;
-    versionString = version.__toString version;
     tag = ver.gitTag;
     atLeast27 = lib.versionAtLeast ver.majMin "2.7";
     baseruby = self.override {
@@ -57,7 +56,7 @@ let
       }:
       stdenv.mkDerivation rec {
         pname = "ruby";
-        version = versionString;
+        inherit version;
 
         src = if useRailsExpress then fetchFromGitHub {
           owner  = "ruby";
