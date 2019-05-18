From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby: --disable-rubygems for baseruby
Date: Sat, 18 May 2019 17:51:42 +0000
Message-ID: <61684.patch.bed62e857f33@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684/commits/bed62e857f33e8f715d13a311da45213ff6cc011
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works just fine, and means we don't run into an issue with RubyGems
trying to install into a different Ruby's prefix when cross-compiling.
See https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-478392799.
---
 pkgs/development/interpreters/ruby/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index e6c8a123041a..038bcf62c581 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -29,11 +29,13 @@ let
     baseruby = self.override {
       useRailsExpress = false;
       docSupport = false;
+      rubygemsSupport = false;
     };
     self = lib.makeOverridable (
       { stdenv, buildPackages, lib
       , fetchurl, fetchpatch, fetchFromSavannah, fetchFromGitHub
       , useRailsExpress ? true
+      , rubygemsSupport ? true
       , zlib, zlibSupport ? true
       , openssl, opensslSupport ? true
       , gdbm, gdbmSupport ? true
@@ -89,7 +91,7 @@ let
             patchLevel = ver.patchLevel;
           })."${ver.majMinTiny}";
 
-        postUnpack = ''
+        postUnpack = opString rubygemsSupport ''
           cp -r ${rubygems} $sourceRoot/rubygems
         '';
 
@@ -135,12 +137,6 @@ let
         installFlags = stdenv.lib.optionalString docSupport "install-doc";
         # Bundler tries to create this directory
         postInstall = ''
-          # Update rubygems
-          pushd rubygems
-          chmod +w bundler/bundler.gemspec
-          ${buildRuby} setup.rb --destdir $GEM_HOME
-          popd
-
           # Remove unnecessary groff reference from runtime closure, since it's big
           sed -i '/NROFF/d' $out/lib/ruby/*/*/rbconfig.rb
 
@@ -161,6 +157,12 @@ let
           EOF
 
           rbConfig=$(find $out/lib/ruby -name rbconfig.rb)
+        '' + opString rubygemsSupport ''
+          # Update rubygems
+          pushd rubygems
+          chmod +w bundler/bundler.gemspec
+          ${buildRuby} setup.rb
+          popd
         '' + opString docSupport ''
           # Prevent the docs from being included in the closure
           sed -i "s|\$(DESTDIR)$devdoc|\$(datarootdir)/\$(RI_BASE_NAME)|" $rbConfig
