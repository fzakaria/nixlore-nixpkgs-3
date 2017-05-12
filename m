From: "Pooyan Khosravi" <pekhee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-modules bundler-env: support `gemspec` keyword
Date: Fri, 12 May 2017 13:44:20 +0000
Message-ID: <25737.patch.a3e11873440c@nixpkgs.nixlore.dev>
In-Reply-To: <25737@nixpkgs.nixlore.dev>
References: <25737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25737/commits/a3e11873440c36eb95b20f057f33f04124585afb
X-GitHub-Login: pekhee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gemspec` keyword asks bundler to read a gemspec file (used when developing
gems) for dependencies but we didn't export gemspecs with Gemfile.

Most gemspecs depend on their lib directory. For example to find out which
version current gem is. This fix exports lib directory when there is a gemspec.

This shouldn't change anything since:

1. Only gems come with a gemspec and developing gems requires this functionality
2. Gems are built via `buildRubyGem` therefore this script has nothing to do
with runtime functionality of any gem including those developed with it
---
 .../ruby-modules/bundler-env/default.nix       | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index 57ca23d41436..ee957195b6ed 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -12,6 +12,7 @@
 , gemfile ? null
 , lockfile ? null
 , gemset ? null
+, gemspec ? null
 , ruby ? defs.ruby
 , gemConfig ? defaultGemConfig
 , postBuild ? null
@@ -32,6 +33,9 @@ let
     if pname == null then null
     else gems."${pname}" or (throw "bundlerEnv: gem ${pname} not found");
 
+  fileNames = builtins.attrNames(builtins.readDir(gemdir));
+  defaultGemspec = lib.findFirst (path: lib.hasSuffix ".gemspec" path) null fileNames;
+
   gemfile' =
     if gemfile == null then gemdir + "/Gemfile"
     else gemfile;
@@ -44,6 +48,10 @@ let
     if gemset == null then gemdir + "/gemset.nix"
     else gemset;
 
+  gemspec' =
+    if gemspec == null && defaultGemspec != null then "${gemdir}/${defaultGemspec}"
+    else gemspec;
+
   importedGemset = import gemset';
 
   filteredGemset = (lib.filterAttrs (name: attrs:
@@ -74,14 +82,20 @@ let
       gemPath = map (gemName: gems."${gemName}") (attrs.dependencies or []);
     }));
 
+  # Gemspecs usually depend on lib or more
+  gemspecConfFile = ''
+    cp -R ${gemdir}/lib $out/lib
+    cp ${gemspec'} $out/
+  '';
+
   # We have to normalize the Gemfile.lock, otherwise bundler tries to be
   # helpful by doing so at run time, causing executables to immediately bail
   # out. Yes, I'm serious.
-  confFiles = runCommand "gemfile-and-lockfile" {} ''
+  confFiles = runCommand "gemfile-and-lockfile" {} (''
     mkdir -p $out
     cp ${gemfile'} $out/Gemfile
     cp ${lockfile'} $out/Gemfile.lock
-  '';
+  '' + lib.optionalString (gemspec' != null && gemdir != null) gemspecConfFile);
 
   envPaths = lib.attrValues gems ++ lib.optional (!hasBundler) bundler;
 
