From: "Burke Libbey" <burke@libbey.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solargraph: Document the original bundle, not the bundlerApp's:
Date: Mon, 30 Mar 2020 19:06:26 +0000
Message-ID: <83804.patch.a1cb3084a1e1@nixpkgs.nixlore.dev>
In-Reply-To: <83804@nixpkgs.nixlore.dev>
References: <83804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83804/commits/a1cb3084a1e19aa64d438c1e2696228c87724c76
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bundlerApp creates a bundle, but when running solargraph as a
bundlerApp, you would ~always want to interact with the original bundle,
not the one containing solargraph and its dependencies.
---
 ...inal-bundle-rather-than-solargraph-s.patch | 63 +++++++++++++++++++
 .../ruby-modules/solargraph/default.nix       | 11 +++-
 2 files changed, 73 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ruby-modules/solargraph/0001-Analyze-original-bundle-rather-than-solargraph-s.patch

diff --git a/pkgs/development/ruby-modules/solargraph/0001-Analyze-original-bundle-rather-than-solargraph-s.patch b/pkgs/development/ruby-modules/solargraph/0001-Analyze-original-bundle-rather-than-solargraph-s.patch
new file mode 100644
index 000000000000..39cf16a07e2a
--- /dev/null
+++ b/pkgs/development/ruby-modules/solargraph/0001-Analyze-original-bundle-rather-than-solargraph-s.patch
@@ -0,0 +1,63 @@
+From 001be3372c4244a16effc1e77e4005c0aaab705f Mon Sep 17 00:00:00 2001
+From: Burke Libbey <burke@libbey.me>
+Date: Mon, 30 Mar 2020 14:37:17 -0400
+Subject: [PATCH] Analyze original bundle rather than solargraph's
+
+---
+ lib/solargraph/documentor.rb | 33 +++++++++++++++++++++++++++++++--
+ 1 file changed, 31 insertions(+), 2 deletions(-)
+
+diff --git a/lib/solargraph/documentor.rb b/lib/solargraph/documentor.rb
+index 402ff7fd..bab04239 100644
+--- a/lib/solargraph/documentor.rb
++++ b/lib/solargraph/documentor.rb
+@@ -26,8 +26,8 @@ module Solargraph
+         yd = YARD::Registry.yardoc_file_for_gem(name, "= #{version}")
+         if !yd || @rebuild
+           @out.puts "Documenting #{name} #{version}"
+-          `yard gems #{name} #{version} #{@rebuild ? '--rebuild' : ''}`
+-          yd = YARD::Registry.yardoc_file_for_gem(name, "= #{version}")
++          `echo "ENV.replace(Bundler.original_env) ; Bundler.reset!" | yard gems --load /dev/stdin #{name} #{version} #{@rebuild ? '--rebuild' : ''}`
++          yd = with_original_bundle { YARD::Registry.yardoc_file_for_gem(name, "= #{version}") }
+           # HACK: Ignore errors documenting bundler
+           if !yd && name != 'bundler'
+             @out.puts "#{name} #{version} YARD documentation failed"
+@@ -53,6 +53,35 @@ module Solargraph
+       false
+     end
+ 
++    # wow, ok. so.
++    #
++    # bundler, yard, solargraph, rubygems... none of these are very happy to
++    # operate on a *different* bundle when running from a bundle, but this is
++    # precisely what we want to do when installing solargraph outside of a
++    # bundle.
++    #
++    # So, what we have to do is maintain two separate search spaces for
++    # Gem::Specification.stubs_for.
++    #
++    # We could have just been lazy and cleared it all the time to have it
++    # regenerate the cache constantly but this wasn't much harder.
++    def with_original_bundle
++      solargraph_stubs = Gem::Specification.class_variable_get(:@@stubs)
++      begin
++        Bundler.with_original_env do
++          Gem::Specification.class_variable_set(:@@stubs, nil)
++          @@bundled_stubs ||= begin
++            Gem::Specification.stubs_for('whatever')
++            Gem::Specification.class_variable_get(:@@stubs)
++          end
++          Gem::Specification.class_variable_set(:@@stubs, @@bundled_stubs)
++          yield
++        end
++      ensure
++        Gem::Specification.class_variable_set(:@@stubs, solargraph_stubs)
++      end
++    end
++
+     def self.specs_from_bundle directory
+       Solargraph.with_clean_env do
+         Dir.chdir directory do
+-- 
+2.25.1
+
diff --git a/pkgs/development/ruby-modules/solargraph/default.nix b/pkgs/development/ruby-modules/solargraph/default.nix
index ff9b1bac321c..2753b9e78495 100644
--- a/pkgs/development/ruby-modules/solargraph/default.nix
+++ b/pkgs/development/ruby-modules/solargraph/default.nix
@@ -1,10 +1,19 @@
-{ lib, bundlerApp, bundlerUpdateScript }:
+{ lib, defaultGemConfig, bundlerApp, bundlerUpdateScript }:
 
 bundlerApp {
   pname = "solargraph";
   exes = ["solargraph"  "solargraph-runtime"];
   gemdir = ./.;
 
+  # Solargraph tries to analyze the active bundle, but bundlerApp creates a bundle.
+  # This patch hacks it to look at the original bundle instead.
+  gemConfig = defaultGemConfig // {
+    solargraph = attrs: {
+      patches = [ ./0001-Analyze-original-bundle-rather-than-solargraph-s.patch ];
+      dontBuild = false;
+    };
+  };
+
   passthru.updateScript = bundlerUpdateScript "solargraph";
 
   meta = with lib; {
