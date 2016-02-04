From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remove need for Gemfile
Date: Thu, 04 Feb 2016 14:59:52 +0000
Message-ID: <12818.patch.cdb2d78a1bdb@nixpkgs.nixlore.dev>
In-Reply-To: <12818@nixpkgs.nixlore.dev>
References: <12818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12818/commits/cdb2d78a1bdb5f6e305e41964f8ba1c923b233ee
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/ruby/bundler-env/default.nix | 19 +-------------
 .../ruby/bundler-env/gen-bin-stubs.rb         | 26 ++++++-------------
 2 files changed, 9 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index c7570d815e3b..5fe76927bb91 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default.nix
@@ -7,7 +7,7 @@
 , tree
 }@defs:
 
-{ name, gemset, gemfile, lockfile, ruby ? defs.ruby, gemConfig ? defaultGemConfig
+{ name, gemset, lockfile, ruby ? defs.ruby, gemConfig ? defaultGemConfig
 , postBuild ? null
 , document ? []
 , meta ? {}
@@ -35,21 +35,6 @@ let
       gemName = name;
       gemPath = map (gemName: gems."${gemName}") (attrs.dependencies or []);
     }));
-  # We have to normalize the Gemfile.lock, otherwise bundler tries to be
-  # helpful by doing so at run time, causing executables to immediately bail
-  # out. Yes, I'm serious.
-  confFiles = runCommand "gemfile-and-lockfile" {} ''
-    mkdir -p $out
-    cp ${gemfile} $out/Gemfile
-    cp ${lockfile} $out/Gemfile.lock
-
-    cd $out
-    chmod +w Gemfile.lock
-    source ${rubygems}/nix-support/setup-hook
-    export GEM_PATH=${bundler}/${ruby.gemPath}
-    ${ruby}/bin/ruby -rubygems -e \
-      "require 'bundler'; Bundler.definition.lock('Gemfile.lock')"
-  '';
   envPaths = lib.attrValues gems ++ lib.optional (!hasBundler) bundler;
   bundlerEnv = buildEnv {
     inherit name ignoreCollisions;
@@ -60,7 +45,6 @@ let
 
       ${ruby}/bin/ruby ${./gen-bin-stubs.rb} \
         "${ruby}/bin/ruby" \
-        "${confFiles}/Gemfile" \
         "$out/${ruby.gemPath}" \
         "${bundler}/${ruby.gemPath}" \
         ${shellEscape (toString envPaths)}
@@ -79,7 +63,6 @@ let
           name = "interactive-${name}-environment";
           nativeBuildInputs = [ ruby bundlerEnv ];
           shellHook = ''
-            export BUNDLE_GEMFILE=${confFiles}/Gemfile
             export BUNDLE_PATH=${bundlerEnv}/${ruby.gemPath}
             export GEM_HOME=${bundlerEnv}/${ruby.gemPath}
             export GEM_PATH=${bundlerEnv}/${ruby.gemPath}
diff --git a/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb b/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb
index fac9c9ad9446..eb64344cfa1d 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb
+++ b/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb
@@ -1,15 +1,11 @@
-require 'rbconfig'
-require 'rubygems'
-require 'rubygems/specification'
 require 'fileutils'
 
 # args/settings
 out = ENV["out"]
-ruby = ARGV[0]
-gemfile = ARGV[1]
-bundle_path = ARGV[2]
-bundler_gem_path = ARGV[3]
-paths = ARGV[4].split
+ruby = ARGV.shift
+bundle_path = ARGV.shift
+bundler_gem_path = ARGV.shift
+paths = ARGV.shift.split
 
 # generate binstubs
 FileUtils.mkdir_p("#{out}/bin")
@@ -19,6 +15,7 @@ paths.each do |path|
   name = File.read("#{path}/nix-support/gem-meta/name")
   executables = File.read("#{path}/nix-support/gem-meta/executables").split
   executables.each do |exe|
+    path_to_exe = "#{path}/bin/#{exe}"
     File.open("#{out}/bin/#{exe}", "w") do |f|
       f.write(<<-EOF)
 #!#{ruby}
@@ -29,16 +26,9 @@ paths.each do |path|
 # this file is here to facilitate running it.
 #
 
-ENV["BUNDLE_GEMFILE"] = "#{gemfile}"
-ENV["BUNDLE_PATH"] = "#{bundle_path}"
-
-gem_path = ENV["GEM_PATH"]
-ENV["GEM_PATH"] = "\#{gem_path}\#{":" unless gem_path.nil? || gem_path.empty?}#{bundler_gem_path}"
-
-require 'rubygems'
-require 'bundler/setup'
-
-load Gem.bin_path(#{name.inspect}, #{exe.inspect})
+unless system(#{path_to_exe.dump}, *ARGV)
+  fail %(#{path_to_exe.dump} #{ARGV.join(' ')} failed with \#$?)
+end
 EOF
       FileUtils.chmod("+x", "#{out}/bin/#{exe}")
     end
