From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/71] passthru ruby, make stdenv overridable
Date: Sun, 26 Oct 2014 20:11:32 +0000
Message-ID: <4677.patch.2b0750f87a64@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/2b0750f87a64fb582eb18d5dece6a09b5be4bf6f
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index 6e83b4e611bc..07cfefeae62e 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -5,6 +5,7 @@ lib.makeOverridable (
 { name
 , ruby ? defs.ruby
 , rubygems ? (rubygemsFun ruby)
+, stdenv ? ruby.stdenv
 , namePrefix ? "${ruby.name}" + "-"
 , buildInputs ? []
 , doCheck ? false
@@ -13,7 +14,8 @@ lib.makeOverridable (
 , gemPath ? []
 , ...} @ attrs:
 
-ruby.stdenv.mkDerivation (attrs // {
+stdenv.mkDerivation (attrs // {
+  inherit ruby rubygems;
   inherit doCheck;
 
   buildInputs = [ rubygems makeWrapper git ] ++ buildInputs;
