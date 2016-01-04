From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Most alternative gem servers actually use /gems/<gem>-<version>.gem
Date: Mon, 04 Jan 2016 23:00:01 +0000
Message-ID: <12149.patch.d1adf4757b66@nixpkgs.nixlore.dev>
In-Reply-To: <12149@nixpkgs.nixlore.dev>
References: <12149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12149/commits/d1adf4757b669f0de6f6a10b7fdcf073518d88d7
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Servers like https://rails-assets.org use /gems URIs, instead of /downloads URIs.
/downloads may gives 404 errors in servers that aren't https://rubygems.org

At the same time, https://rubygems.org also accepts the /gems URI.
---
 .../version-management/redmine/generate_nix_requirements.rb     | 2 +-
 pkgs/development/interpreters/ruby/bundler-env/default.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/redmine/generate_nix_requirements.rb b/pkgs/applications/version-management/redmine/generate_nix_requirements.rb
index ed47d52c9c1b..4e62d4b32786 100644
--- a/pkgs/applications/version-management/redmine/generate_nix_requirements.rb
+++ b/pkgs/applications/version-management/redmine/generate_nix_requirements.rb
@@ -31,7 +31,7 @@ lockfile.specs.each do |s|
   Dir.chdir TMP_DIR do
     filename = `gem fetch #{s.name} -v #{s.version.to_s}`.split()[1]
     hash = `sha256sum #{filename}.gem`
-    url = "#{GEMSERVER}/downloads/#{filename}.gem"
+    url = "#{GEMSERVER}/gems/#{filename}.gem"
     puts url
     requirements[s.name] = { :version => s.version.to_s, 
                              :hash => hash.split().first,
diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index 9fa6e52c4557..720b1f53dcf9 100644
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
