From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] Revert "Merge pull request #13998 from namore/add-rake-pkg"
Date: Tue, 26 Apr 2016 09:01:56 +0000
Message-ID: <14995.patch.5ab13933e3c7@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/5ab13933e3c7de304c681d3e393afc9e64a86c15
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice that this was opened against the 15.09 branch, so
merging this was a mistake on my part, sorry.

This reverts commit b997ce6237ac6aa899b87e4fccaa78d6cfc39c64, reversing
changes made to d8a1eaa142c2573753fc69361ec8ae267b47bff5.
---
 .../tools/build-managers/rake/Gemfile           |  2 --
 .../tools/build-managers/rake/Gemfile.lock      | 13 -------------
 .../tools/build-managers/rake/default.nix       | 17 -----------------
 .../tools/build-managers/rake/gemset.nix        |  9 ---------
 pkgs/top-level/all-packages.nix                 |  2 --
 5 files changed, 43 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/rake/Gemfile
 delete mode 100644 pkgs/development/tools/build-managers/rake/Gemfile.lock
 delete mode 100644 pkgs/development/tools/build-managers/rake/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/rake/gemset.nix

diff --git a/pkgs/development/tools/build-managers/rake/Gemfile b/pkgs/development/tools/build-managers/rake/Gemfile
deleted file mode 100644
index bd1ff6faa65c..000000000000
--- a/pkgs/development/tools/build-managers/rake/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'rake'
diff --git a/pkgs/development/tools/build-managers/rake/Gemfile.lock b/pkgs/development/tools/build-managers/rake/Gemfile.lock
deleted file mode 100644
index cbea90ab1a9a..000000000000
--- a/pkgs/development/tools/build-managers/rake/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    rake (11.1.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  rake
-
-BUNDLED WITH
-   1.10.5
diff --git a/pkgs/development/tools/build-managers/rake/default.nix b/pkgs/development/tools/build-managers/rake/default.nix
deleted file mode 100644
index 3cf85b5fcb51..000000000000
--- a/pkgs/development/tools/build-managers/rake/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib, bundlerEnv, ruby }:
-
-bundlerEnv {
-  name = "rake-11.1.1";
-
-  inherit ruby;
-  gemfile = ./Gemfile;
-  lockfile = ./Gemfile.lock;
-  gemset = ./gemset.nix;
-  
-  meta = with lib; {
-    description = "A software task management and build automation tool";
-    homepage = https://github.com/ruby/rake;
-    license  = with licenses; mit;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/build-managers/rake/gemset.nix b/pkgs/development/tools/build-managers/rake/gemset.nix
deleted file mode 100644
index efea7a79dbb1..000000000000
--- a/pkgs/development/tools/build-managers/rake/gemset.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "rake" = {
-    version = "11.1.1";
-    source = {
-      type = "gem";
-      sha256 = "0h8wcic2xh3lv7yvs05pqnfqb80jyl488f7136lgxmajb0s1rqhg";
-    };
-  };
-}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54b35d131c16..814d0847cd02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9302,8 +9302,6 @@ let
 
   radius = callPackage ../servers/radius { };
 
-  rake = callPackage ../development/tools/build-managers/rake { };
-  
   redis = callPackage ../servers/nosql/redis { };
 
   redstore = callPackage ../servers/http/redstore { };
