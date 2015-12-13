From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: add libobjc to buildInputs of pkgs.bundlerEnv
Date: Sun, 13 Dec 2015 19:09:36 +0000
Message-ID: <11685.patch.9a59517757fe@nixpkgs.nixlore.dev>
In-Reply-To: <11685@nixpkgs.nixlore.dev>
References: <11685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11685/commits/9a59517757fe19418254025c2ed04d1d36584f2e
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby/bundler-env/default-gem-config.nix       |  5 -----
 .../interpreters/ruby/bundler-env/default.nix     | 15 ++++++++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/bundler-env/default-gem-config.nix b/pkgs/development/interpreters/ruby/bundler-env/default-gem-config.nix
index 36925bcdf558..d7c430d2c0d9 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default-gem-config.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default-gem-config.nix
@@ -70,7 +70,6 @@ in
       "--with-exslt-lib=${libxslt}/lib"
       "--with-exslt-include=${libxslt}/include"
     ] ++ lib.optional stdenv.isDarwin "--with-iconv-dir=${libiconv}";
-    buildInputs = lib.optional stdenv.isDarwin darwin.libobjc;
   };
 
   pg = attrs: {
@@ -124,10 +123,6 @@ in
     '';
   };
 
-  unf_ext = attrs: {
-    buildInputs = lib.optional stdenv.isDarwin darwin.libobjc;
-  };
-
   xapian-ruby = attrs: {
     # use the system xapian
     buildInputs = [ xapian pkgconfig zlib ];
diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index 9fa6e52c4557..754d053282f1 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default.nix
@@ -1,6 +1,6 @@
 { stdenv, runCommand, writeText, writeScript, writeScriptBin, ruby, lib
 , callPackage, defaultGemConfig, fetchurl, fetchgit, buildRubyGem , bundler_HEAD
-, git
+, git, darwin
 }@defs:
 
 # This is a work-in-progress.
@@ -38,10 +38,15 @@ let
       src = (fetchers."${attrs.source.type}" attrs);
     };
 
-  applyGemConfigs = attrs:
-    if gemConfig ? "${attrs.name}"
-    then attrs // gemConfig."${attrs.name}" attrs
-    else attrs;
+  applyGemConfigs = oldAttrs:
+    let
+      attrs = {
+        buildInputs = lib.optional stdenv.isDarwin darwin.libobjc;
+      } // oldAttrs;
+    in
+      if gemConfig ? "${attrs.name}"
+      then attrs // gemConfig."${attrs.name}" attrs
+      else attrs;
 
   needsPatch = attrs:
     (attrs ? patches) || (attrs ? prePatch) || (attrs ? postPatch);
