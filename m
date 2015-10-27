From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bundler-head: use record-playback rather than leaveDotGit
Date: Tue, 27 Oct 2015 19:20:17 +0000
Message-ID: <10652.patch.af66b02bd17f@nixpkgs.nixlore.dev>
In-Reply-To: <10652@nixpkgs.nixlore.dev>
References: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652/commits/af66b02bd17f1da891921118a6ce9b60f50fbd07
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: this breaks many rubygems since it removes git from the
buildInputs of buildRubyGem.
---
 pkgs/build-support/fetchgit/nix-prefetch-git        | 3 ++-
 pkgs/build-support/record-playback/record-command   | 7 ++++++-
 pkgs/development/interpreters/ruby/bundler-head.nix | 9 +++++----
 pkgs/development/interpreters/ruby/gem.nix          | 4 ++--
 pkgs/top-level/all-packages.nix                     | 6 +++---
 5 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 22d46257075e..1dfe9a2bdc5f 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -262,7 +262,8 @@ clone_user_rev() {
     eval "$NIX_PREFETCH_GIT_CHECKOUT_HOOK"
     if test -z "$leaveDotGit"; then
         echo "removing \`.git'..." >&2
-        find $dir -name .git\* | xargs rm -rf
+        # don't remove .gitignore
+        find $dir -name .git | xargs rm -rf
     else
         find $dir -name .git | while read gitdir; do
             make_deterministic_repo "$(readlink -f "$gitdir/..")"
diff --git a/pkgs/build-support/record-playback/record-command b/pkgs/build-support/record-playback/record-command
index 03c23f8f5272..2e010b1f7abb 100755
--- a/pkgs/build-support/record-playback/record-command
+++ b/pkgs/build-support/record-playback/record-command
@@ -9,8 +9,13 @@ fi
 # played-back stderr is not interfered with
 [ -n "${RECORD_PLAYBACK_LOG_FD:-}" ] || RECORD_PLAYBACK_LOG_FD=2
 
+# If someone can explain why wrapping the printfs in curly braces and
+# directing fd2 to /dev/null is necessary to avoid "Bad file
+# descriptor" error when invoked from buildRubyGems's 'gem build', I'd
+# much appreciate it. (Observed on darwin, so maybe that's to blame.)
 warn() {
-  { printf "$@"; printf "\n"; } >&$RECORD_PLAYBACK_LOG_FD
+  { printf "$@" >&$RECORD_PLAYBACK_LOG_FD; } 2>/dev/null
+  { printf "\n" >&$RECORD_PLAYBACK_LOG_FD; } 2>/dev/null
 }
 
 cmd="$1"; shift
diff --git a/pkgs/development/interpreters/ruby/bundler-head.nix b/pkgs/development/interpreters/ruby/bundler-head.nix
index e31f63dccf06..0213b5c36eab 100644
--- a/pkgs/development/interpreters/ruby/bundler-head.nix
+++ b/pkgs/development/interpreters/ruby/bundler-head.nix
@@ -1,13 +1,14 @@
-{ buildRubyGem, coreutils, fetchgit }:
+{ buildRubyGem, coreutils, fetchgitRecord, record-playback }:
 
 buildRubyGem {
   name = "bundler-2015-01-11";
-  src = fetchgit {
+  src = fetchgitRecord {
     url = "https://github.com/bundler/bundler.git";
     rev = "a2343c9eabf5403d8ffcbca4dea33d18a60fc157";
-    sha256 = "06qsai4ac3i2xlr7nbc4anh4cy6jd9jjf3rpj254g9gwshqv0qgr";
-    leaveDotGit = true;
+    sha256 = "11s7mpx330lp1c640pq21rd60iz799838kjykf360lphq02y1d45";
+    recordCommands = [ "ls-files -z" ];
   };
+  buildInputs = [ record-playback ];
   dontPatchShebangs = true;
   postInstall = ''
     find $out -type f -perm -0100 | while read f; do
diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index dd6338cd813d..3a8121160fde 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -1,4 +1,4 @@
-{ lib, ruby, rubygemsFun, fetchurl, makeWrapper, git } @ defs:
+{ lib, ruby, rubygemsFun, fetchurl, makeWrapper } @ defs:
 
 lib.makeOverridable (
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (attrs // {
   inherit ruby rubygems;
   inherit doCheck;
 
-  buildInputs = [ ruby rubygems makeWrapper git ] ++ buildInputs;
+  buildInputs = [ ruby rubygems makeWrapper ] ++ buildInputs;
 
   name = namePrefix + name;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0901bf98684d..7902cd708b3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5126,9 +5126,9 @@ let
     ruby = ruby_2_1_3;
   };
   bundler = callPackage ../development/interpreters/ruby/bundler.nix { };
-  bundler_HEAD = import ../development/interpreters/ruby/bundler-head.nix {
-    inherit buildRubyGem coreutils fetchgit;
-  };
+  bundler_HEAD = callPackage ../development/interpreters/ruby/bundler-head.nix { };
+  #  inherit buildRubyGem coreutils fetchgit;
+  #};
   defaultGemConfig = callPackage ../development/interpreters/ruby/bundler-env/default-gem-config.nix { };
   buildRubyGem = callPackage ../development/interpreters/ruby/gem.nix { };
   bundlerEnv = callPackage ../development/interpreters/ruby/bundler-env { };
