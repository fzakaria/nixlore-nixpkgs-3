From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] inherit the correct rake in buildRubyGem
Date: Fri, 08 Aug 2014 03:26:05 +0000
Message-ID: <3491.patch.d95ec8a0efc8@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/d95ec8a0efc825b6b4203365b168e305154d6961
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this avoids accidentally depending on Ruby 1.9.3's rake for *every* gem
---
 pkgs/development/interpreters/ruby/gems.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index bf37fdeb70db..3eed57d7d5ec 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -10,10 +10,9 @@
 { ruby, callPackage, pkgs }:
 
 let
-  buildRubyGem = callPackage ./gem.nix { inherit ruby; };
   lib = ruby.stdenv.lib;
 self = rec {
-  inherit buildRubyGem;
+  buildRubyGem = callPackage ./gem.nix { inherit ruby rake; };
 
   # import an attrset full of gems, then override badly behaved ones
   importGems = file: args:
