From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/71] remove depsPath
Date: Sun, 26 Oct 2014 20:11:05 +0000
Message-ID: <4677.patch.020b204767bb@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/020b204767bb099702b5f27e263b37a2ecc16f93
X-GitHub-Login: cstrahan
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
