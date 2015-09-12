From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: buildRubyGem: Don't use fetchgit with leaveDotGit
Date: Sat, 12 Sep 2015 16:36:15 +0000
Message-ID: <9830.patch.e6e912646152@nixpkgs.nixlore.dev>
In-Reply-To: <9830@nixpkgs.nixlore.dev>
References: <9830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9830/commits/e6e9126461527ca58b74d00a817f9fe89c7969ed
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchgit used with the leaveDotGit option is currently extremely
nondeterministic (issue #8567), so we should get rid of it.
However, Ruby gems currently use leaveDotGit since it's standard
practice to use `git ls-files -z` in gemspecs. So add a fake 'git'
command to the gem builder's path that emulates it.
---
 .../interpreters/ruby/bundix/gemset.nix       |  4 ++--
 .../interpreters/ruby/bundler-env/default.nix |  1 -
 .../interpreters/ruby/bundler-head.nix        |  3 +--
 pkgs/development/interpreters/ruby/gem.nix    | 23 +++++++++++++------
 .../interpreters/ruby/load-ruby-env.nix       |  1 -
 5 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/bundix/gemset.nix b/pkgs/development/interpreters/ruby/bundix/gemset.nix
index f8f6546671d9..e1c785d1badb 100644
--- a/pkgs/development/interpreters/ruby/bundix/gemset.nix
+++ b/pkgs/development/interpreters/ruby/bundix/gemset.nix
@@ -5,7 +5,7 @@
       type = "git";
       url = "https://github.com/cstrahan/bundix.git";
       rev = "c879cf901ff8084b4c97aaacfb5ecbdb0f95cc03";
-      sha256 = "05kmdnq4qa5h8l3asv05cjpnyplnqqx6hrqybj2cjlzmdxnkkgyj";
+      sha256 = "1v0mg5wq09bvdv2lf9gb7an2ak7i5jr3lrv23q0k0q122jb64zfv";
       fetchSubmodules = false;
     };
     dependencies = [
@@ -19,4 +19,4 @@
       sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
     };
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index b51a6d49bd3d..aa15edfaa014 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default.nix
@@ -30,7 +30,6 @@ let
   };
   fetchers.git = attrs: fetchgit {
     inherit (attrs.source) url rev sha256 fetchSubmodules;
-    leaveDotGit = true;
   };
 
   applySrc = attrs:
diff --git a/pkgs/development/interpreters/ruby/bundler-head.nix b/pkgs/development/interpreters/ruby/bundler-head.nix
index 0aa6e9f90ce1..caa8947946d1 100644
--- a/pkgs/development/interpreters/ruby/bundler-head.nix
+++ b/pkgs/development/interpreters/ruby/bundler-head.nix
@@ -5,8 +5,7 @@ buildRubyGem {
   src = fetchgit {
     url = "https://github.com/bundler/bundler.git";
     rev = "a2343c9eabf5403d8ffcbca4dea33d18a60fc157";
-    sha256 = "1p7kzhmicfljy9n7nq3qh6lvrsckiq76ddypf6s55gfh1l98z4k9";
-    leaveDotGit = true;
+    sha256 = "016awzfr27sb6112pq3xl0gi8jisnzph7kdhxa6767p09yz09bgj";
   };
   dontPatchShebangs = true;
   postInstall = ''
diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index dd6338cd813d..b34d20c29bd3 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -1,4 +1,4 @@
-{ lib, ruby, rubygemsFun, fetchurl, makeWrapper, git } @ defs:
+{ lib, ruby, rubygemsFun, fetchurl, makeWrapper, writeScriptBin } @ defs:
 
 lib.makeOverridable (
 
@@ -14,11 +14,25 @@ lib.makeOverridable (
 , gemPath ? []
 , ...} @ attrs:
 
+let
+  # A fake 'git' command that only supports 'ls-files -z'
+  # Bundler itself & several gems require this.
+  fakeGit = writeScriptBin "git" ''
+    #!${stdenv.shell}
+    if [ "$*" = "ls-files -z" ]; then
+        find -type f -printf '%P\0'
+    else
+        echo "fakeGit: Don't know how to handle git $@" >&2
+        exit 1
+    fi
+  '';
+in
+
 stdenv.mkDerivation (attrs // {
   inherit ruby rubygems;
   inherit doCheck;
 
-  buildInputs = [ ruby rubygems makeWrapper git ] ++ buildInputs;
+  buildInputs = [ ruby rubygems makeWrapper fakeGit ] ++ buildInputs;
 
   name = namePrefix + name;
 
@@ -57,11 +71,6 @@ stdenv.mkDerivation (attrs // {
   buildPhase = ''
     runHook preBuild
 
-    # TODO: Investigate. The complete working tree is touched by fetchgit.
-    if [ -d .git ]; then
-      git reset
-    fi
-
     gemspec=$(find . -name '*.gemspec')
     echo "found the following gemspecs:"
     echo "$gemspec"
diff --git a/pkgs/development/interpreters/ruby/load-ruby-env.nix b/pkgs/development/interpreters/ruby/load-ruby-env.nix
index c4356ed5f50f..005f0687fa62 100644
--- a/pkgs/development/interpreters/ruby/load-ruby-env.nix
+++ b/pkgs/development/interpreters/ruby/load-ruby-env.nix
@@ -38,7 +38,6 @@ let
   };
   fetchers.git = attrs: fetchgit {
     inherit (attrs.src) url rev sha256 fetchSubmodules;
-    leaveDotGit = true;
   };
 
   instantiate = (attrs:
