From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundlerEnv: fix wrapping of programs
Date: Sat, 19 Mar 2016 19:13:40 +0000
Message-ID: <14061.patch.53c9edef343c@nixpkgs.nixlore.dev>
In-Reply-To: <14061@nixpkgs.nixlore.dev>
References: <14061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14061/commits/53c9edef343c5ed66bc2f5acf8501d82414b02cc
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the GEM_PATH after ruby is started is not reliable enough. In
some cases rubygems would have already loaded and ignore these settings.

Fixes #14048
---
 .../interpreters/ruby/bundler-env/gen-bin-stubs.rb            | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb b/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb
index fac9c9ad9446..fa77682cfd59 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb
+++ b/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb
@@ -32,10 +32,8 @@ paths.each do |path|
 ENV["BUNDLE_GEMFILE"] = "#{gemfile}"
 ENV["BUNDLE_PATH"] = "#{bundle_path}"
 
-gem_path = ENV["GEM_PATH"]
-ENV["GEM_PATH"] = "\#{gem_path}\#{":" unless gem_path.nil? || gem_path.empty?}#{bundler_gem_path}"
+Gem.use_paths("#{bundler_gem_path}", ENV["GEM_PATH"])
 
-require 'rubygems'
 require 'bundler/setup'
 
 load Gem.bin_path(#{name.inspect}, #{exe.inspect})
