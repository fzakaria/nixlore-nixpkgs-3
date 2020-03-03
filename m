From: "Andrew Childs" <andrew.childs@bibo.com.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby-modules: prevent BUNDLE_PATH from leaking from the environment
Date: Tue, 03 Mar 2020 11:50:47 +0000
Message-ID: <81612.patch.75473a412ba1@nixpkgs.nixlore.dev>
In-Reply-To: <81612@nixpkgs.nixlore.dev>
References: <81612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81612/commits/75473a412ba1263f9625c87367e8734931f2c8a5
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundled-common/default.nix      | 1 +
 pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb | 1 +
 pkgs/development/ruby-modules/bundler-app/default.nix         | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
index 3248214790d7..4dcd0dce1f90 100644
--- a/pkgs/development/ruby-modules/bundled-common/default.nix
+++ b/pkgs/development/ruby-modules/bundled-common/default.nix
@@ -123,6 +123,7 @@ let
             makeWrapper "$i" $out/bin/$(basename "$i") \
               --set BUNDLE_GEMFILE ${confFiles}/Gemfile \
               --set BUNDLE_FROZEN 1 \
+              --unset BUNDLE_PATH \
               --set GEM_HOME ${basicEnv}/${ruby.gemPath} \
               --set GEM_PATH ${basicEnv}/${ruby.gemPath}
           done
diff --git a/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb b/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb
index db32068cf98e..68b27064e845 100644
--- a/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb
+++ b/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb
@@ -33,6 +33,7 @@ paths.each do |path|
 
 ENV["BUNDLE_GEMFILE"] = #{gemfile.dump}
 ENV['BUNDLE_FROZEN'] = '1'
+ENV.delete('BUNDLE_PATH')
 ENV["GEM_HOME"] = #{bundle_path.dump}
 ENV["GEM_PATH"] = #{bundle_path.dump}
 
diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index 3d69a8d17f69..e3cb83a94a6f 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -54,6 +54,7 @@ in
     ${(lib.concatMapStrings (s: "makeWrapper $out/bin/$(basename ${s}) $srcdir/${s} " +
                                 "--set BUNDLE_GEMFILE ${basicEnv.confFiles}/Gemfile "+
                                 "--set BUNDLE_FROZEN 1 "+
+                                "--unset BUNDLE_PATH "+
                                 "--set GEM_HOME ${basicEnv}/${ruby.gemPath} "+
                                 "--set GEM_PATH ${basicEnv}/${ruby.gemPath} "+
                                 "--run \"cd $srcdir\";\n") scripts)}
