From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildRubyGem: use defaultGemConfig as well
Date: Mon, 21 Mar 2016 00:06:16 +0000
Message-ID: <14096.patch.f212669e866c@nixpkgs.nixlore.dev>
In-Reply-To: <14096@nixpkgs.nixlore.dev>
References: <14096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14096/commits/f212669e866c1dfdf8f3f2fe7e83927272c3269f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/bundler-env/default.nix      |   9 +-
 pkgs/development/ruby-modules/gem/default.nix | 110 +++++++++++-------
 2 files changed, 68 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index d5e2154ab3b3..4e37ebd31500 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -18,16 +18,9 @@ let
 
   shellEscape = x: "'${lib.replaceChars ["'"] [("'\\'" + "'")] x}'";
   importedGemset = import gemset;
-  applyGemConfigs = attrs:
-    (if gemConfig ? "${attrs.gemName}"
-    then attrs // gemConfig."${attrs.gemName}" attrs
-    else attrs);
-  configuredGemset = lib.flip lib.mapAttrs importedGemset (name: attrs:
-    applyGemConfigs (attrs // { gemName = name; })
-  );
   hasBundler = builtins.hasAttr "bundler" importedGemset;
   bundler = if hasBundler then gems.bundler else defs.bundler.override (attrs: { inherit ruby; });
-  gems = lib.flip lib.mapAttrs configuredGemset (name: attrs:
+  gems = lib.flip lib.mapAttrs importedGemset (name: attrs:
     buildRubyGem ((removeAttrs attrs ["source"]) // attrs.source // {
       inherit ruby;
       gemName = name;
diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index b96d9b0ad373..b6cf4f08b686 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -19,44 +19,52 @@
 # $out/bin.
 
 { lib, fetchurl, fetchgit, makeWrapper, git, darwin
-, ruby, bundler
+, ruby, bundler, defaultGemConfig
 } @ defs:
 
-lib.makeOverridable (
+let
+  toArgs = x:
+    if x == null then ""
+    else toString (map lib.escapeShellArg x);
+in
 
-{ name ? null
-, gemName
-, version ? null
-, type ? "gem"
-, document ? [] # e.g. [ "ri" "rdoc" ]
-, platform ? "ruby"
-, ruby ? defs.ruby
-, stdenv ? ruby.stdenv
-, namePrefix ? (let
-    rubyName = builtins.parseDrvName ruby.name;
-  in "${rubyName.name}${rubyName.version}-")
-, buildInputs ? []
-, doCheck ? false
-, meta ? {}
-, patches ? []
-, gemPath ? []
-, dontStrip ? true
-, remotes ? ["https://rubygems.org"]
 # Assume we don't have to build unless strictly necessary (e.g. the source is a
 # git checkout).
 # If you need to apply patches, make sure to set `dontBuild = false`;
+{ gemName
+, buildFlags ? []
+, buildInputs ? []
+, doCheck ? false
+, document ? [] # e.g. [ "ri" "rdoc" ]
 , dontBuild ? true
+, dontStrip ? true
+, gemConfig ? defs.defaultGemConfig
+, gemPath ? []
+, meta ? {}
+, passthru ? {}
+, patches ? []
+, platform ? "ruby"
 , propagatedBuildInputs ? []
 , propagatedUserEnvPkgs ? []
-, buildFlags ? null
-, passthru ? {}
+, remotes ? ["https://rubygems.org"]
+, ruby ? defs.ruby
+, stdenv ? ruby.stdenv
+, type ? "gem"
+, version ? null
 , ...} @ attrs:
 
 let
-  toArgs = x:
-    if x == null then ""
+  applyGemConfig = attrs:
+    if gemConfig ? "${gemName}" then
+      attrs // gemConfig."${gemName}" attrs
     else
-      toString (map lib.escapeShellArg x);
+      attrs;
+  name = attrs.name or (
+    let
+      x = builtins.parseDrvName ruby.name;
+    in
+      "${x.name}${x.version}-${gemName}-${version}"
+  );
   src = attrs.src or (
     if type == "gem" then
       fetchurl {
@@ -76,24 +84,43 @@ let
     then "-N"
     else "--document ${lib.concatStringsSep "," document}";
 
+  attrs_ = applyGemConfig (attrs // {
+    inherit
+      buildFlags
+      buildInputs
+      doCheck
+      document
+      dontBuild
+      dontStrip
+      gemName
+      gemPath
+      meta
+      name
+      passthru
+      patches
+      platform
+      propagatedBuildInputs
+      propagatedUserEnvPkgs
+      remotes
+      ruby
+      stdenv
+      src
+      type
+      version
+      ;
+  });
 in
 
-stdenv.mkDerivation (attrs // {
-  inherit ruby;
-  inherit doCheck;
-  inherit dontBuild;
-  inherit dontStrip;
-  inherit type;
+let
+  attrs = attrs_;
+in
 
+stdenv.mkDerivation (attrs // {
   buildInputs = [
     ruby makeWrapper
   ] ++ lib.optionals (type == "git") [ git bundler ]
     ++ lib.optional stdenv.isDarwin darwin.libobjc
-    ++ buildInputs;
-
-  name = attrs.name or "${namePrefix}${gemName}-${version}";
-
-  inherit src;
+    ++ attrs.buildInputs;
 
   phases = attrs.phases or [ "unpackPhase" "patchPhase" "buildPhase" "installPhase" "fixupPhase" ];
 
@@ -168,7 +195,7 @@ stdenv.mkDerivation (attrs // {
       ${src} \
       ${attrs.rev} \
       ${version} \
-      ${toArgs buildFlags}
+      ${toArgs attrs.buildFlags}
     ''}
 
     ${lib.optionalString (type == "gem") ''
@@ -202,11 +229,8 @@ stdenv.mkDerivation (attrs // {
     runHook postInstall
   '';
 
-  propagatedBuildInputs = gemPath ++ propagatedBuildInputs;
-  propagatedUserEnvPkgs = gemPath ++ propagatedUserEnvPkgs;
+  propagatedBuildInputs = gemPath ++ attrs.propagatedBuildInputs;
+  propagatedUserEnvPkgs = gemPath ++ attrs.propagatedUserEnvPkgs;
 
-  passthru = passthru // { isRubyGem = true; };
-  inherit meta;
+  passthru = attrs.passthru // { isRubyGem = true; };
 })
-
-)
