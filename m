From: "Sean Bartell" <yotann@yotann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: disable PaX mprotect() hardening
Date: Fri, 28 Oct 2016 17:09:11 +0000
Message-ID: <19953.patch.74d4923b9e10@nixpkgs.nixlore.dev>
In-Reply-To: <19953@nixpkgs.nixlore.dev>
References: <19953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19953/commits/74d4923b9e10738ac429cde75a6f8a27c913b609
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to run Gitlab.
---
 pkgs/development/interpreters/ruby/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 7126a5140c36..a487be7110d8 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -124,6 +124,8 @@ let
         installFlags = stdenv.lib.optionalString docSupport "install-doc";
         # Bundler tries to create this directory
         postInstall = ''
+          paxmark m $out/bin/ruby
+
           # Update rubygems
           pushd rubygems
           $out/bin/ruby setup.rb
