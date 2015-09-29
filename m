From: "Allan Espinosa" <allan.espinosa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: change the default gem download location
Date: Tue, 29 Sep 2015 08:35:21 +0000
Message-ID: <10129.patch.2887f04947a3@nixpkgs.nixlore.dev>
In-Reply-To: <10129@nixpkgs.nixlore.dev>
References: <10129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10129/commits/2887f04947a34a52f98831c6f806a288228e1b0f
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using ${baseRemote}/gems/${name}-${version}.gem will make the fetchers
work against private gem repositories like Sonatype Nexua and Geminabox.

Rubygems uses this base location by default as written in
https://github.com/rubygems/rubygems/blob/master/lib/rubygems/remote_fetcher.rb#L173 .
---
 pkgs/development/interpreters/ruby/bundler-env/default.nix | 2 +-
 pkgs/development/interpreters/ruby/gem.nix                 | 2 +-
 pkgs/development/interpreters/ruby/load-ruby-env.nix       | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index b51a6d49bd3d..bac203e40d4e 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default.nix
@@ -25,7 +25,7 @@ let
 
   fetchers.path = attrs: attrs.source.path;
   fetchers.gem = attrs: fetchurl {
-    url = "${attrs.source.source or "https://rubygems.org"}/downloads/${gemName attrs}";
+    url = "${attrs.source.source or "https://rubygems.org"}/gems/${gemName attrs}";
     inherit (attrs.source) sha256;
   };
   fetchers.git = attrs: fetchgit {
diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index dd6338cd813d..6a4fd818a2d0 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (attrs // {
   src = if attrs ? src
     then attrs.src
     else fetchurl {
-      url = "http://rubygems.org/downloads/${attrs.name}.gem";
+      url = "http://rubygems.org/gems/${attrs.name}.gem";
       inherit (attrs) sha256;
     };
 
diff --git a/pkgs/development/interpreters/ruby/load-ruby-env.nix b/pkgs/development/interpreters/ruby/load-ruby-env.nix
index c4356ed5f50f..8362825049d2 100644
--- a/pkgs/development/interpreters/ruby/load-ruby-env.nix
+++ b/pkgs/development/interpreters/ruby/load-ruby-env.nix
@@ -33,7 +33,7 @@ let
 
   fetchers.path = attrs: attrs.src.path;
   fetchers.gem = attrs: fetchurl {
-    url = "${attrs.src.source or "https://rubygems.org"}/downloads/${attrs.name}-${attrs.version}.gem";
+    url = "${attrs.src.source or "https://rubygems.org"}/gems/${attrs.name}-${attrs.version}.gem";
     inherit (attrs.src) sha256;
   };
   fetchers.git = attrs: fetchgit {
