From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] remove depsPath
Date: Fri, 08 Aug 2014 03:26:03 +0000
Message-ID: <3491.patch.d6c3eeaeafd3@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/d6c3eeaeafd385a8a561647ee3d82a09b7e8bd6f
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index b3b18e7bbe0b..dc6f7419a219 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -12,7 +12,6 @@
 
 let
   rubygems = rubygemsFun ruby;
-  depsPath = lib.concatStringsSep ":" (map (g: "${g}/${ruby.gemPath}") gemPath);
 
 in ruby.stdenv.mkDerivation (attrs // {
   inherit doCheck;
