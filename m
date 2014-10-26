From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/71] ruby: patching gems works
Date: Sun, 26 Oct 2014 20:11:51 +0000
Message-ID: <4677.patch.bd5374664663@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/bd5374664663bbf1c2675c100eee8cfe14c6d148
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/ruby/bundix/gemset.nix       |  2 +-
 .../interpreters/ruby/bundler-env.nix         | 41 +++++++++++++------
 .../interpreters/ruby/package-1.8.rb          | 29 +++++++++++++
 3 files changed, 59 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/interpreters/ruby/package-1.8.rb

diff --git a/pkgs/development/interpreters/ruby/bundix/gemset.nix b/pkgs/development/interpreters/ruby/bundix/gemset.nix
index 2222cc984eaa..a2c633f903c0 100644
--- a/pkgs/development/interpreters/ruby/bundix/gemset.nix
+++ b/pkgs/development/interpreters/ruby/bundix/gemset.nix
@@ -19,4 +19,4 @@
       sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
     };
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/interpreters/ruby/bundler-env.nix b/pkgs/development/interpreters/ruby/bundler-env.nix
index 262b925d7088..cb80d7c8f254 100644
--- a/pkgs/development/interpreters/ruby/bundler-env.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env.nix
@@ -37,24 +37,33 @@ let
     then attrs // fixes."${attrs.name}" attrs
     else attrs;
 
+  needsPatch = attrs:
+    (attrs ? patches) || (attrs ? prePatch) || (attrs ? postPatch);
+
   # patch a gem or source tree.
   # for gems, the gem is unpacked, patched, and then repacked.
   # see: https://github.com/fedora-ruby/gem-patch/blob/master/lib/rubygems/patcher.rb
-  applyPatches = { attrs }:
-    if (!(attrs ? patches))
+  applyPatches = attrs:
+    if !needsPatch attrs
     then attrs
     else attrs // { src =
       stdenv.mkDerivation {
         name = gemName attrs;
         phases = [ "unpackPhase" "patchPhase" "installPhase" ];
-        buildInputs = [ ruby ];
-        inherit (attrs) patches;
+        buildInputs = [ ruby ] ++ attrs.buildInputs or [];
+        patches = attrs.patches or [ ];
+        prePatch = attrs.prePatch or "true";
+        postPatch = attrs.postPatch or "true";
         unpackPhase = ''
           runHook preUnpack
 
           if [[ -f ${attrs.src} ]]; then
             isGem=1
-            gem unpack ${attrs.src} --target=contents
+            # we won't know the name of the directory that RubyGems creates,
+            # so we'll just use a glob to find it and move it over.
+            gem unpack ${attrs.src} --target=container
+            cp -r container/* contents
+            rm -r container
           else
             cp -r ${attrs.src} contents
             chmod -R +w contents
@@ -66,25 +75,33 @@ let
         installPhase = ''
           runHook preInstall
 
-          mkdir build
           if [[ -n "$isGem" ]]; then
             ${writeScript "repack.rb" ''
               #!${ruby}/bin/ruby
               require 'rubygems'
+              require 'rubygems/package'
               require 'fileutils'
 
+              if defined?(Encoding.default_internal)
+                Encoding.default_internal = Encoding::UTF_8
+                Encoding.default_external = Encoding::UTF_8
+              end
+
+              if Gem::VERSION < '2.0'
+                load "${./package-1.8.rb}"
+              end
+
               out = ENV['out']
               files = Dir['**/{.[^\.]*,*}']
+
               package = Gem::Package.new("${attrs.src}")
               patched_package = Gem::Package.new(package.spec.file_name)
               patched_package.spec = package.spec.clone
               patched_package.spec.files = files
 
-              # Change dir and build the patched gem
-              Dir.chdir("../build") do
-                patched_package.build false
-              end
-              FileUtils.cp "../build/#{package.file_name}" out
+              patched_package.build(false)
+
+              FileUtils.cp(patched_package.spec.file_name, out)
             ''}
           else
             cp -r . out
@@ -96,7 +113,7 @@ let
     };
 
   instantiate = (attrs:
-    applyFixes (applySrc attrs)
+    applyPatches (applyFixes (applySrc attrs))
   );
 
   instantiated = lib.flip lib.mapAttrs (import gemset) (name: attrs:
diff --git a/pkgs/development/interpreters/ruby/package-1.8.rb b/pkgs/development/interpreters/ruby/package-1.8.rb
new file mode 100644
index 000000000000..079b65f97ece
--- /dev/null
+++ b/pkgs/development/interpreters/ruby/package-1.8.rb
@@ -0,0 +1,29 @@
+require 'rubygems/installer'
+require 'rubygems/builder'
+
+# Simulate RubyGems 2.0 behavior.
+
+module Gem::Package
+  def self.new(gem)
+    @gem = gem
+    self
+  end
+
+  def self.extract_files(dir)
+    installer = Gem::Installer.new @gem
+    installer.unpack(dir)
+  end
+
+  def self.build(skip_validation=false)
+    builder = Gem::Builder.new(spec)
+    builder.build
+  end
+
+  def self.spec=(spec)
+    @spec = spec
+  end
+
+  def self.spec
+    @spec ||= Gem::Installer.new(@gem).spec
+  end
+end
