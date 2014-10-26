From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/71] loadRubyEnv instantiates sources
Date: Sun, 26 Oct 2014 20:11:19 +0000
Message-ID: <4677.patch.4d3932a29e61@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/4d3932a29e614419edf0972f0892e6e9b0dbfab7
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundix.nix | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/bundix.nix b/pkgs/development/interpreters/ruby/bundix.nix
index 4f745cfd62a8..f662517b2de9 100644
--- a/pkgs/development/interpreters/ruby/bundix.nix
+++ b/pkgs/development/interpreters/ruby/bundix.nix
@@ -1,9 +1,38 @@
-{rubyLibsWith, callPackage, lib}:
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
 
 {
+  # Loads a set containing a ruby environment definition. The set's `gemset`
+  # key is expected to contain a set of gems. Optionally, the `ruby_version`
+  # key can be set to a string. A gem definition looks like this:
+  #
+  #  rack-test = {
+  #    name = "rack-test-0.6.2";
+  #    src = {
+  #      type = "url";
+  #      url = "https://rubygems.org/downloads/rack-test-0.6.2.gem";
+  #      sha256 = "01mk715ab5qnqf6va8k3hjsvsmplrfqpz6g58qw4m3l8mim0p4ky";
+  #    };
+  #    dependencies = [ "rack" ];
+  #  };
   loadRubyEnv = path: config:
     let
-      expr = callPackage path {};
+      expr = import path;
+      gemset = lib.mapAttrs (name: attrs:
+        attrs // {
+          src = (builtins.getAttr attrs.src.type sourceInstantiators) attrs.src;
+          dontBuild = !(attrs.src.type == "git");
+        }
+      ) expr.gemset;
       ruby = config.ruby;
       rubyLibs = rubyLibsWith ruby;
       gems = rubyLibs.importGems gemset (config.gemOverrides or (gemset: {}));
