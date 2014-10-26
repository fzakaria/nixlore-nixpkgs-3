From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/71] misc. cleanup
Date: Sun, 26 Oct 2014 20:11:24 +0000
Message-ID: <4677.patch.857f017a0d28@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/857f017a0d28a48fce37d8a71a3633b9f48e0950
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundix.nix | 45 ---------------
 pkgs/development/interpreters/ruby/fixes.nix  | 13 ++---
 pkgs/development/interpreters/ruby/gem.nix    | 10 ++--
 pkgs/development/interpreters/ruby/gems.nix   | 57 -------------------
 .../interpreters/ruby/import-gems.nix         | 57 +++++++++++++++++++
 .../interpreters/ruby/load-ruby-env.nix       | 51 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 7 files changed, 122 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/development/interpreters/ruby/bundix.nix
 delete mode 100644 pkgs/development/interpreters/ruby/gems.nix
 create mode 100644 pkgs/development/interpreters/ruby/import-gems.nix
 create mode 100644 pkgs/development/interpreters/ruby/load-ruby-env.nix

diff --git a/pkgs/development/interpreters/ruby/bundix.nix b/pkgs/development/interpreters/ruby/bundix.nix
deleted file mode 100644
index 691b4c5e9799..000000000000
--- a/pkgs/development/interpreters/ruby/bundix.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{rubyLibsWith, callPackage, lib, fetchurl, fetchgit}:
-
-let
-
-  sourceInstantiators = {
-    # Many ruby people use `git ls-files` to compose their gemspecs.
-    git = (attrs: fetchgit { inherit (attrs) url rev sha256 leaveDotGit; });
-    url = (attrs: fetchurl { inherit (attrs) url sha256; });
-  };
-
-in
-
-{
-  # Loads a set containing a ruby environment definition. The set's `gemset`
-  # key is expected to contain a set of gems. Optionally, the `ruby_version`
-  # key can be set to a string. A gem definition looks like this:
-  #
-  #  rack-test = {
-  #    name = "rack-test-0.6.2";
-  #    src = {
-  #      type = "url";
-  #      url = "https://rubygems.org/downloads/rack-test-0.6.2.gem";
-  #      sha256 = "01mk715ab5qnqf6va8k3hjsvsmplrfqpz6g58qw4m3l8mim0p4ky";
-  #    };
-  #    dependencies = [ "rack" ];
-  #  };
-  loadRubyEnv = path: config:
-    let
-      expr = import path;
-      gemset = lib.mapAttrs (name: attrs:
-        attrs // {
-          src = (builtins.getAttr attrs.src.type sourceInstantiators) attrs.src;
-          dontBuild = !(attrs.src.type == "git");
-        }
-      ) expr.gemset;
-      ruby = config.ruby;
-      rubyLibs = rubyLibsWith ruby;
-      gems = rubyLibs.importGems gemset (config.gemOverrides or (gemset: {}));
-    in {
-      inherit ruby gems; # TODO: Set ruby using expr.rubyVersion if not given.
-      gemPath = map (drv: "${drv}") (
-        builtins.filter (value: lib.isDerivation value) (lib.attrValues gems)
-      );
-    };
-}
diff --git a/pkgs/development/interpreters/ruby/fixes.nix b/pkgs/development/interpreters/ruby/fixes.nix
index 7314bc2a0083..eebda22263ac 100644
--- a/pkgs/development/interpreters/ruby/fixes.nix
+++ b/pkgs/development/interpreters/ruby/fixes.nix
@@ -21,21 +21,20 @@
 , which, postgresql, v8_3_16_14, clang }:
 
 let
-  id = x: x;
+  const = x: y: x;
   v8 = v8_3_16_14;
 
-  gems = lib.mapAttrs (name: config:
-    if (lib.isDerivation config) then config
-    else (instantiate name config)
+  gems = lib.mapAttrs (name: attrs:
+    if (lib.isDerivation attrs) then attrs
+    else (instantiate name attrs)
   ) gemset;
 
   instantiate = (name: attrs:
     let
-      # Turn dependency strings into actual derivations.
       gemPath = map (name: gems."${name}") (attrs.dependencies or []);
-      fixedAttrs = (fixes."${name}" or id) attrs;
+      fixedAttrs = attrs // (fixes."${name}" or const {}) attrs;
     in
-      buildRubyGem (fixedAttrs // { inherit gemPath; })
+      buildRubyGem (fixedAttrs // { name = "${name}-${attrs.version}"; inherit gemPath; })
   );
 
   fixes = {
diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index ce0b8e15fec2..b136cb0de9b2 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -1,13 +1,12 @@
 { ruby, fetchurl, rake, rubygemsFun, makeWrapper, lib, git }:
 
 { name
-, namePrefix ? "ruby${ruby.majorVersion}" + "-"
+, namePrefix ? "${ruby.name}" + "-"
 , buildInputs ? []
 , doCheck ? false # TODO: fix this
 , dontBuild ? true
 , meta ? {}
 , gemPath ? []
-, testTask ? "test"
 , ...} @ attrs:
 
 let
@@ -60,7 +59,10 @@ in ruby.stdenv.mkDerivation (attrs // {
 
     gemspec=`find . -name '*.gemspec'`
     output=`gem build $gemspec`
-    gempkg=`echo $output|grep -oP 'File: \K(.*)'`
+
+    gem build $gemspec | tee .output
+    gempkg=`cat .output | grep -oP 'File: \K(.*)'`
+    rm .output
 
     echo "Gem package built: $gempkg"
 
@@ -103,7 +105,7 @@ in ruby.stdenv.mkDerivation (attrs // {
     mkdir -p $out/nix-support
 
     cat > $out/nix-support/setup-hook <<EOF
-    if [[ "$GEM_PATH" != *$out* ]]; then
+    if [[ "\$GEM_PATH" != *$out* ]]; then
       addToSearchPath GEM_PATH $out/${ruby.gemPath}
     fi
     EOF
diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
deleted file mode 100644
index 2dd1739d49f7..000000000000
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-# is a pretty good interface for calling rubygems
-#
-# since there are so many rubygems, and we don't want to manage them all,
-# proposed design pattern is keep your gem dependencies in a local file
-# (hopefully managed with nix-bundle)
-#
-# use rubyLibs.importGems to call the local file, which has access to all
-# the stuff in here
-
-{ ruby, callPackage, pkgs }:
-
-let
-  buildRubyGem = callPackage ./gem.nix { inherit ruby; };
-  lib = ruby.stdenv.lib;
-
-  # A set of gems that everyone needs.
-  common = {
-    bundler = {
-      name = "bundler-1.6.5";
-      sha256 = "1s4x0f5by9xs2y24jk6krq5ky7ffkzmxgr4z1nhdykdmpsi2zd0l";
-    };
-
-    rake = {
-      name = "rake-10.3.2";
-      sha256 = "0nvpkjrpsk8xxnij2wd1cdn6arja9q11sxx4aq4fz18bc6fss15m";
-      dependencies = [ "bundler" ];
-    };
-  };
-
-  fixGems = gemset: callPackage ./fixes.nix { inherit buildRubyGem gemset ruby; };
-
-in
-
-(fixGems common) // {
-  inherit buildRubyGem;
-
-  # Import an attribute set of gems and apply a set of overrides. Nixpkgs fixes
-  # popular gems that don't behave. If you specify your own override for a gem,
-  # the one distributed with nixpgks will not be applied.
-  #
-  # Example:
-  #
-  #   importGems ./gems.nix (gemset: {
-  #     pg = buildRubyGem (gemset.pg // {
-  #       buildInputs = [ postgresql ];
-  #     });
-  #   });
-  importGems = file: args:
-    let
-      # 1. Load set of gem names and versions from a bundix-created expression.
-      gemset = if (builtins.isAttrs file) then file else (callPackage file { });
-      # 2. Allow gems to be overriden by providing a derivation yourself.
-      config = gemset // (args gemset);
-      # 3.
-      gems = fixGems config;
-    in gems;
-}
diff --git a/pkgs/development/interpreters/ruby/import-gems.nix b/pkgs/development/interpreters/ruby/import-gems.nix
new file mode 100644
index 000000000000..0efc7a7e2ee2
--- /dev/null
+++ b/pkgs/development/interpreters/ruby/import-gems.nix
@@ -0,0 +1,57 @@
+# is a pretty good interface for calling rubygems
+#
+# since there are so many rubygems, and we don't want to manage them all,
+# proposed design pattern is keep your gem dependencies in a local file
+# (hopefully managed with nix-bundle)
+#
+# use rubyLibs.importGems to call the local file, which has access to all
+# the stuff in here
+
+{ ruby, callPackage, pkgs }:
+
+let
+  buildRubyGem = callPackage ./gem.nix { inherit ruby; };
+  lib = ruby.stdenv.lib;
+
+  # A set of gems that everyone needs.
+  common = {
+    bundler = {
+      name = "bundler-1.6.5";
+      sha256 = "1s4x0f5by9xs2y24jk6krq5ky7ffkzmxgr4z1nhdykdmpsi2zd0l";
+    };
+
+    rake = {
+      name = "rake-10.3.2";
+      sha256 = "0nvpkjrpsk8xxnij2wd1cdn6arja9q11sxx4aq4fz18bc6fss15m";
+      dependencies = [ "bundler" ];
+    };
+  };
+
+  fixGems = gemset: callPackage ./fixes.nix { inherit buildRubyGem gemset ruby; };
+
+in
+
+(fixGems common) // {
+  inherit buildRubyGem;
+
+  # Import an attribute set of gems and apply a set of overrides. Nixpkgs fixes
+  # popular gems that don't behave. If you specify your own override for a gem,
+  # the one distributed with nixpgks will not be applied.
+  #
+  # Example:
+  #
+  #   importGems ./gems.nix (gemset: {
+  #     pg = buildRubyGem (gemset.pg // {
+  #       buildInputs = [ postgresql ];
+  #     });
+  #   });
+  importGems = file: gemOverrides:
+    let
+      # 1. Load set of gem names and versions from a bundix-created expression.
+      gemset = if (builtins.isAttrs file) then file else (callPackage file { });
+      # 2. Allow gems to be overriden by providing a derivation yourself.
+      config = gemset // (gemOverrides gemset);
+      # 3.
+      gems = fixGems config;
+    in gems;
+}
diff --git a/pkgs/development/interpreters/ruby/load-ruby-env.nix b/pkgs/development/interpreters/ruby/load-ruby-env.nix
new file mode 100644
index 000000000000..e2f61d82d8bf
--- /dev/null
+++ b/pkgs/development/interpreters/ruby/load-ruby-env.nix
@@ -0,0 +1,51 @@
+{rubyLibsWith, callPackage, lib, fetchurl, fetchgit}:
+
+let
+
+  sourceInstantiators = {
+    # Many ruby people use `git ls-files` to compose their gemspecs.
+    git = (attrs: fetchgit { inherit (attrs) url rev sha256 leaveDotGit; });
+    url = (attrs: fetchurl { inherit (attrs) url sha256; });
+  };
+
+in
+
+{
+  # Loads a set containing a ruby environment definition. The set's `gemset`
+  # key is expected to contain a set of gems. A gemset definition looks like this:
+  #
+  #  {
+  #    gemset = {
+  #      rack-test = {
+  #        version = "0.6.2";
+  #        src = {
+  #          type = "url";
+  #          url = "https://rubygems.org/downloads/rack-test-0.6.2.gem";
+  #          sha256 = "01mk715ab5qnqf6va8k3hjsvsmplrfqpz6g58qw4m3l8mim0p4ky";
+  #        };
+  #        dependencies = [ "rack" ];
+  #      };
+  #    };
+  #  }
+  loadRubyEnv = expr: config:
+    let
+      expr' =
+        if builtins.isAttrs expr
+        then expr
+        else import expr;
+      gemset = lib.mapAttrs (name: attrs:
+        attrs // {
+          src = (sourceInstantiators."${attrs.src.type}") attrs.src;
+          dontBuild = !(attrs.src.type == "git");
+        }
+      ) expr'.gemset;
+      ruby = config.ruby;
+      rubyLibs = rubyLibsWith ruby;
+      gems = rubyLibs.importGems gemset (config.gemOverrides or (gemset: {}));
+      gemPath = map (drv: "${drv}") (
+        builtins.filter lib.isDerivation (lib.attrValues gems)
+      );
+    in {
+      inherit ruby gems gemPath;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e85d18f01edf..3a80854850ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4045,13 +4045,11 @@ let
   ruby_2_0 = ruby_2_0_0;
   ruby_2_1 = ruby_2_1_3;
 
-  rubyLibsWith = ruby: callPackage ../development/interpreters/ruby/gems.nix {
+  rubyLibsWith = ruby: callPackage ../development/interpreters/ruby/import-gems.nix {
     inherit ruby;
   };
 
-  loadRubyEnv = (callPackage ../development/interpreters/ruby/bundix.nix {
-    inherit rubyLibsWith;
-  }).loadRubyEnv;
+  loadRubyEnv = (callPackage ../development/interpreters/ruby/load-ruby-env.nix { }).loadRubyEnv;
 
   rubyLibs_1_8_7 = rubyLibsWith ruby_1_8_7;
   rubyLibs_1_9_3 = rubyLibsWith ruby_1_9_3;
