From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/71] ruby: various fixes
Date: Sun, 26 Oct 2014 20:11:46 +0000
Message-ID: <4677.patch.1a1e6cfc04c9@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/1a1e6cfc04c9123f622d6db9c7ac5ba3832dc30b
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix    | 34 ++++++++++---------
 .../interpreters/ruby/load-ruby-env.nix       |  2 +-
 2 files changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index ec263d568b82..5516646f920d 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (attrs // {
       inherit (attrs) sha256;
     };
 
+  phases = [ "unpackPhase" "patchPhase" "buildPhase" "checkPhase" "installPhase" "fixupPhase" ];
+
   # The source is expected to either be a gem package or a directory.
   #
   # - Gem packages are already built, so they don't even need to be unpacked.
@@ -40,7 +42,7 @@ stdenv.mkDerivation (attrs // {
     if [[ $src =~ $gemRegex ]]
     then
       runHook preUnpack
-      echo "Source is a gem package, won't unpack."
+      echo "source is a gem package, won't unpack"
       gempkg=$src
       dontBuild=1
       runHook postUnpack
@@ -60,14 +62,20 @@ stdenv.mkDerivation (attrs // {
       git reset
     fi
 
-    gemspec=`find . -name '*.gemspec'`
-    output=`gem build $gemspec`
+    gemspec=$(find . -name '*.gemspec')
+    echo "found the following gemspecs:"
+    echo "$gemspec"
+
+    gemspec=$(echo "$gemspec" | head -n1)
+    echo "building $gemspec"
+
+    exec 3>&1
+    output=$(gem build $gemspec | tee >(cat - >&3))
+    exec 3>&-
 
-    gem build $gemspec | tee .output
-    gempkg=`cat .output | grep -oP 'File: \K(.*)'`
-    rm .output
+    gempkg=$(echo "$output" | grep -oP 'File: \K(.*)')
 
-    echo "Gem package built: $gempkg"
+    echo "gem package built: $gempkg"
 
     runHook postBuild
   '';
@@ -90,7 +98,9 @@ stdenv.mkDerivation (attrs // {
       --backtrace \
       $gempkg $gemFlags -- $buildFlags
 
-    rm -frv $out/${ruby.gemPath}/cache # don't keep the .gem file here
+    # Yes, we really do need the $out/${ruby.gemPath}/cache.
+    # This is very important in order for many parts of RubyGems/Bundler to not blow up.
+    # See https://github.com/bundler/bundler/issues/3327
 
     mkdir -p $out/bin
     for prog in $out/${ruby.gemPath}/gems/*/bin/*; do
@@ -113,14 +123,6 @@ stdenv.mkDerivation (attrs // {
     fi
     EOF
 
-    # Copy the gem file to the cache.
-    # This is very important in order for many parts of Bundler to not blow up.
-    # See https://github.com/bundler/bundler/issues/3327
-    gemname=$(basename $out/${ruby.gemPath}/gems/*).gem
-    echo "caching $gemname"
-    mkdir $out/${ruby.gemPath}/cache
-    cp $gempkg $out/${ruby.gemPath}/cache/$gemname
-
     runHook postInstall
   '';
 
diff --git a/pkgs/development/interpreters/ruby/load-ruby-env.nix b/pkgs/development/interpreters/ruby/load-ruby-env.nix
index a7cdf8d0dac5..913e2cb39f2c 100644
--- a/pkgs/development/interpreters/ruby/load-ruby-env.nix
+++ b/pkgs/development/interpreters/ruby/load-ruby-env.nix
@@ -37,7 +37,7 @@ let
     inherit (attrs.src) sha256;
   };
   fetchers.git = attrs: fetchgit {
-    inherit (attrs.src) url rev sha256;
+    inherit (attrs.src) url rev sha256 fetchSubmodules;
     leaveDotGit = true;
   };
 
