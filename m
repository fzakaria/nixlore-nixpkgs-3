From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.5.10 -> 19.6.4
Date: Tue, 15 Dec 2026 06:05:08 +0000
Message-ID: <602647.patch.ecd79c553059@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647/commits/ecd79c553059db9b5d8123262447880a24ac5705
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/gitlab-org/gitlab/-/blob/v19.6.4-ee/CHANGELOG.md
Assisted-by: Google Gemini 4
---
 pkgs/by-name/gi/gitaly/git-data.json          |   6 +-
 pkgs/by-name/gi/gitaly/package.nix            |   6 +-
 .../gitlab-elasticsearch-indexer/package.nix  |   4 +-
 pkgs/by-name/gi/gitlab-kas/package.nix        |   6 +-
 pkgs/by-name/gi/gitlab-pages/package.nix      |   6 +-
 pkgs/by-name/gi/gitlab-shell/package.nix      |   6 +-
 .../remove-hardcoded-locations.patch          |  13 -
 pkgs/by-name/gi/gitlab/data.json              |  21 +-
 .../gi/gitlab/gitlab-workhorse/default.nix    |   4 +-
 pkgs/by-name/gi/gitlab/package.nix            |  38 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile        | 134 ++--
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock   | 582 +++++++++---------
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix     | 488 +++++++--------
 pkgs/by-name/gi/gitlab/update.py              |   1 -
 14 files changed, 619 insertions(+), 696 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/git-data.json b/pkgs/by-name/gi/gitaly/git-data.json
index c0e6edcc8b44..ab388e9a5b3c 100644
--- a/pkgs/by-name/gi/gitaly/git-data.json
+++ b/pkgs/by-name/gi/gitaly/git-data.json
@@ -1,5 +1,5 @@
 {
-  "version": "2.54.1-9914fdad",
-  "rev": "9914fdad1cfbce6930287ff51f19dc044e3d8dc5",
-  "hash": "sha256-pUVuR9o3PwtmZ/289kBT42d9jXOX+n0uy3nKTnWhZFU="
+  "version": "2.55.1-7b83f409",
+  "rev": "7b83f4091edabe34e9c7103fbab6216ef1d5fa00",
+  "hash": "sha256-RXynwDiR8bZ2kX8drtIqXkX3UP6HskN/DEoKZH4ydTY="
 }
diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index 775dda14c2a0..b5329992fbb7 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.10";
+  version = "19.6.4";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,10 +21,10 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-pWhtcruUdwVJ70NCd2hFUQZWTXflag0q9erMbiTC68A=";
+      hash = "sha256-8XohBcJfl+nCiA+nZaBkzxYWrRDwTgVqma7B5QdICRk=";
     };
 
-    vendorHash = "sha256-oQwSX0FZ38ahGoaPf3cEL/lkkbXictNP4ZK0AEojfjY=";
+    vendorHash = "sha256-bI4So8DfrehWfrJxR7BtpYSOWlOyWGO90Hv9lgZBwZU=";
 
     ldflags = [
       "-X ${gitaly_package}/internal/version.version=${version}"
diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
index 07b3bd5c5b9c..11bef8ad3667 100644
--- a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
+++ b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
@@ -12,14 +12,14 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gitlab-elasticsearch-indexer";
-  version = "5.14.17";
+  version = "5.15.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-elasticsearch-indexer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nCaDje8hxitswoTwl4oeQmH/c8TiSCfgJMXRj6NpsxQ=";
+    hash = "sha256-hLyW8l4jJ2miLWjnGKx16B8kWGtKp1ghY0HkjsWS83A=";
   };
 
   # A dependency rather than an actual package to build.
diff --git a/pkgs/by-name/gi/gitlab-kas/package.nix b/pkgs/by-name/gi/gitlab-kas/package.nix
index 9caad6f4c653..e6d879d40cd2 100644
--- a/pkgs/by-name/gi/gitlab-kas/package.nix
+++ b/pkgs/by-name/gi/gitlab-kas/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-kas";
-  version = "18.6.3";
+  version = "19.6.4";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "cluster-integration/gitlab-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-crKzUQ+51hRgQsICES4tULyrRFw+hjWN9jz+lxYjtew=";
+    hash = "sha256-MWR1mTjEQFUdfCAODOW+J4td7DMuCiYV+UB/Qbgy9JA=";
   };
 
-  vendorHash = "sha256-SSxQH45CVg1v8PKkbU046bAZsZOOPN5U7Cm81n82uRA=";
+  vendorHash = "sha256-+SI9S3qI8w22oJCoRxscGajjPCwMR9Xq2X2jiXBfK4E=";
   subPackages = [ "./cmd/kas" ];
 
   ldflags =
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index e833a49ff671..81a61004148e 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.10";
+  version = "19.6.4";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CGkzuQpmxlf9uq6hU3ztPS8n5M93d8XDVHDjGScjEVA=";
+    hash = "sha256-pIcbfxuzumKRdGsPiFpk/bewgIENgIRBNoAmwfbUF6U=";
   };
 
-  vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
+  vendorHash = "sha256-+ydCipaVYwXTK99RMqxMBGGN6vBX1mlkOxkRoLr88NE=";
   subPackages = [ "." ];
 
   ldflags = [
diff --git a/pkgs/by-name/gi/gitlab-shell/package.nix b/pkgs/by-name/gi/gitlab-shell/package.nix
index 93de29e07c51..211222a13e83 100644
--- a/pkgs/by-name/gi/gitlab-shell/package.nix
+++ b/pkgs/by-name/gi/gitlab-shell/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-shell";
-  version = "14.58.0";
+  version = "14.61.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-shell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DqNYw+M1LetNEVRRj4R3/TS3QD3gaoGSpuDFhHZHEOI=";
+    hash = "sha256-xnejThcqY+u/N0DKcE5CPH7CqZUupwKuJP+AG3SIVdo=";
   };
 
   buildInputs = [
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     ./remove-hardcoded-locations.patch
   ];
 
-  vendorHash = "sha256-S1Qt4uZ4izBxbA1mpEOt+R3vvQbWt7LXfTTGGll5BYw=";
+  vendorHash = "sha256-JYqfJJUMYFzJwtGPuhFIPv5F2/J8YPsuxQQ6w8uoqII=";
 
   subPackages = [
     "cmd/gitlab-shell"
diff --git a/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch
index 9878b8203d0f..b4b43d254e50 100644
--- a/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch
+++ b/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch
@@ -33,16 +33,3 @@ index 6758561e42..f1aaecaf14 100644
  
  	return fmt.Sprintf(`command="%s",%s %s`, command, SSHOptions, k.Value)
  }
-diff --git a/support/gitlab_config.rb b/support/gitlab_config.rb
-index 52ac5eecdb..d96baa3d1b 100644
---- a/support/gitlab_config.rb
-+++ b/support/gitlab_config.rb
-@@ -7,7 +7,7 @@
-   attr_reader :config
- 
-   def initialize
--    @config = YAML.load_file(File.join(ROOT_PATH, 'config.yml'))
-+    @config = YAML.load_file('/run/gitlab/shell-config.yml')
-   end
- 
-   def auth_file
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index 32c5d0c03475..cfc46ec3fe2e 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,16 @@
 {
-  "version": "19.5.10",
-  "repo_hash": "sha256-pYtVNFZjMdYUvPfJupr4PLDWXb8NhxpFCiBCLCCw8cQ=",
-  "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
-  "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
+  "version": "19.6.4",
+  "repo_hash": "sha256-3FPpADo8SgWAKjvro6eGwIO0TaSsPRPDD6QD9ZBrZw8=",
+  "yarn_hash": "sha256-qsRnG85xR5dLiuhDcw91a5lSjupz0yLWSMDpCzSMmRE=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.10-ee",
+  "rev": "v19.6.4-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.10",
-    "GITLAB_KAS_VERSION": "19.5.10",
-    "GITLAB_PAGES_VERSION": "19.5.10",
-    "GITLAB_SHELL_VERSION": "14.58.0",
-    "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.10"
+    "GITALY_SERVER_VERSION": "19.6.4",
+    "GITLAB_KAS_VERSION": "19.6.4",
+    "GITLAB_PAGES_VERSION": "19.6.4",
+    "GITLAB_SHELL_VERSION": "14.61.0",
+    "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.15.0",
+    "GITLAB_WORKHORSE_VERSION": "19.6.4"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 2e9c133668d9..6526c0c4f55e 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.10";
+  version = "19.6.4";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/workhorse";
 
-  vendorHash = "sha256-CeKCuEREgW1Pjo2HHpUNKN2L/DJBbp35pRJiEbNrrPc=";
+  vendorHash = "sha256-dN2Q1sFpXcwOV6dBQy3G5M64Qi1mMFC82ykb25U+Egc=";
   buildInputs = [ git ];
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
   doCheck = false;
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index a5f552548d26..9e8e8b7ec29b 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -1,6 +1,7 @@
 {
   bundlerEnv,
   cacert,
+  dart-sass,
   defaultGemConfig,
   fetchFromGitLab,
   fetchYarnDeps,
@@ -80,7 +81,7 @@ let
               unpackPhase
               nativeBuildInputs
               ;
-            hash = "sha256-rsSoo7T8Vn5ecOAe7M8WzALjZPA6gStJj96cUOARnR8=";
+            hash = "sha256-CYZdihvA+oIvmY44AqVXoQjIG09jJD5DBUZCmWqy48E=";
           };
 
           dontBuild = false;
@@ -122,7 +123,7 @@ let
             unpackPhase
             nativeBuildInputs
             ;
-          hash = "sha256-IBhBTKYLMSURUTCDAxdIB2fX7O8rjWgEQTlOOKvP6pQ=";
+          hash = "sha256-9nNz0BK3Cqh000UGABKvZypda2Bmk4zPPDnzNro8Bzw=";
         };
 
         dontBuild = false;
@@ -166,7 +167,7 @@ let
               cargo fetch
             '';
 
-            hash = "sha256-UzkRSxL+W+nhIHafqxgpUxv++4HSgLo1I42l+Ijv3Pk=";
+            hash = "sha256-ex1diMlJXZf7SxMrqM4uEhw4fYwuhjlVE3p+SPs+u80=";
           };
 
         postPatch = ''
@@ -280,16 +281,12 @@ let
       yarnLock = src + "/yarn.lock";
       hash = data.yarn_hash;
     };
-    frontendIslandsYarnOfflineCache = fetchYarnDeps {
-      # Revert to this when GitLab fixes their frontend_islands yarn.lock
-      yarnLock = src + "/ee/frontend_islands/yarn.lock";
-      hash = data.frontend_islands_yarn_hash;
-    };
 
     nativeBuildInputs = [
       rubyEnv.wrappedRuby
       rubyEnv.bundler
       nodejs_24
+      dart-sass
       git
       cacert
       yarnConfigHook
@@ -312,7 +309,6 @@ let
       # of rake tasks fails.
       GITLAB_LOG_PATH = "log";
       FOSS_ONLY = !gitlabEnterprise;
-      SKIP_FRONTEND_ISLANDS_BUILD = lib.optionalString (!gitlabEnterprise) "true";
 
       SKIP_YARN_INSTALL = 1;
       NODE_OPTIONS = "--max-old-space-size=16384";
@@ -328,25 +324,6 @@ let
 
       patchShebangs scripts/frontend/
       patchShebangs scripts/
-    ''
-    + lib.optionalString gitlabEnterprise ''
-      # Get node modules for frontend islands
-      export HOME=$(mktemp -d)
-      pushd ee/frontend_islands
-      yarn config --offline set yarn-offline-mirror "$frontendIslandsYarnOfflineCache"
-      fixup-yarn-lock yarn.lock
-      yarn install \
-          --frozen-lockfile \
-          --force \
-          --production=false \
-          --ignore-engines \
-          --ignore-platform \
-          --ignore-scripts \
-          --no-progress \
-          --non-interactive \
-          --offline
-      patchShebangs node_modules
-      popd
     '';
 
     buildPhase = ''
@@ -361,6 +338,11 @@ let
       # Apply node_modules patches
       node scripts/frontend/postinstall.js
 
+      # sass-embedded's bundled Dart compiler won't run in the sandbox; use nixpkgs' dart-sass.
+      # https://github.com/sass/embedded-host-node/issues/334
+      substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+        --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
+
       # Creates a `infection_scanner.json` needed for the assets compiler to succeed.
       node scripts/frontend/infection_scanner/infection_scanner.mjs
 
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
index 9cf90ff7c151..acdd604ef0c8 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
@@ -4,7 +4,7 @@ def next?
   File.basename(__FILE__) == "Gemfile.next"
 end
 
-source 'https://rubygems.org'
+source 'https://rubygems.org', cooldown: 7
 
 # Please see https://docs.gitlab.com/ee/development/feature_categorization/#gemfile
 ignore_feature_category = Module.new do
@@ -19,9 +19,9 @@ gem 'auto_freeze', path: 'gems/auto_freeze', feature_category: :rails_platform
 
 # See https://docs.gitlab.com/ee/development/gemfile.html#upgrade-rails for guidelines when upgrading Rails
 if next?
-  gem 'rails', '~> 8.0.0', feature_category: :rails_platform
+  gem 'rails', '~> 8.1.0', feature_category: :rails_platform
 else
-  gem 'rails', '~> 7.2.3', feature_category: :rails_platform
+  gem 'rails', '~> 8.0.0', feature_category: :rails_platform
 end
 
 # Pin Zeitwerk until https://gitlab.com/gitlab-org/omnibus-gitlab/-/issues/9408 is fixed
@@ -29,6 +29,7 @@ gem 'zeitwerk', '= 2.6.18', feature_category: :rails_platform
 
 gem 'activerecord-gitlab', path: 'gems/activerecord-gitlab', feature_category: :rails_platform
 gem 'gitlab-database-data_isolation', path: 'gems/gitlab-database-data_isolation', feature_category: :organization
+gem 'gitlab-platform-database', path: 'gems/gitlab-platform-database', feature_category: :database
 
 gem 'action_dispatch-draw_all',
   path: 'gems/action_dispatch-draw_all',
@@ -47,17 +48,20 @@ gem 'openssl', '~> 3.3.2', feature_category: :shared # rubocop:todo Gemfile/Miss
 gem 'gitlab-safe_request_store', path: 'gems/gitlab-safe_request_store', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'gitlab-safe_string_conversion', path: 'gems/gitlab-safe_string_conversion', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'safe_zip', path: 'gems/safe_zip', feature_category: :job_artifacts
+gem 'gitlab-declarative_enum', path: 'gems/gitlab-declarative_enum', require: 'declarative_enum', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # GitLab Monorepo Gems
 group :monorepo do
   gem 'gitlab-utils', path: 'gems/gitlab-utils', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+  gem 'gitlab-platform-core', path: 'gems/gitlab-platform-core', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'gitlab-configs', path: 'gems/gitlab-configs', feature_category: :settings
   gem 'gitlab-banzai', path: 'gems/gitlab-banzai', feature_category: :markdown
+  gem 'gitlab-diff', path: 'gems/gitlab-diff', feature_category: :source_code_management
   gem 'gitlab-mfe', path: 'gems/gitlab-mfe', feature_category: :compliance_management
-  gem 'gitlab-email_handler', path: 'gems/gitlab-email_handler', require: false,
-    feature_category: :service_desk
 end
 
+gem 'gitlab-email_handler', '~> 0.1.0', require: false, feature_category: :service_desk
+
 gem 'gitlab-backup-cli', path: 'gems/gitlab-backup-cli', require: 'gitlab/backup/cli', feature_category: :backup_restore
 
 gem 'gitlab-secret_detection', '< 1.0', feature_category: :secret_detection
@@ -79,8 +83,8 @@ gem 'faraday-retry', '~> 2.4', feature_category: :shared # rubocop:todo Gemfile/
 gem 'logger', '~> 1.7.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # Authorization
-gem 'declarative_policy', '~> 2.2.0', feature_category: :permissions
-gem 'gitlab-glaz', '~> 2.1.0', feature_category: :permissions
+gem 'declarative_policy', '~> 2.3.0', feature_category: :permissions
+gem 'gitlab-glaz', '~> 2.2.0', feature_category: :permissions
 
 # For source code paths mapping
 gem 'coverband', '6.2.2', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -119,7 +123,7 @@ gem 'openid_connect', '~> 2.3.0', feature_category: :system_access
 # See gem README.md
 gem 'omniauth-salesforce', '~> 1.0.5', path: 'vendor/gems/omniauth-salesforce', feature_category: :system_access
 gem 'omniauth-atlassian-oauth2', '~> 0.2.0', feature_category: :system_access
-gem 'rack-oauth2', '~> 2.2.1', feature_category: :system_access
+gem 'rack-oauth2', '~> 2.3.0', feature_category: :system_access
 gem 'jwt', '~> 2.10.3', feature_category: :system_access
 
 # Kerberos authentication. EE-only
@@ -148,7 +152,7 @@ gem 'acme-client', '~> 2.0.19', feature_category: :pages
 gem 'browser', '~> 5.3.1', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # OS detection for usage ping
-gem 'ohai', '~> 19.1.16', feature_category: :product_analytics
+gem 'ohai', '~> 19.1.16', require: false, feature_category: :service_ping
 
 # GPG
 gem 'gpgme', '~> 2.0.27', feature_category: :source_code_management
@@ -162,15 +166,12 @@ gem 'net-ldap', '~> 0.20.0', feature_category: :system_access
 # API
 gem 'grape', '~> 3.2', feature_category: :api
 gem 'grape-entity', '~> 1.1.0', feature_category: :api
-gem 'grape-swagger', '~> 2.1.4', group: [:development, :test], feature_category: :api
-gem 'grape-swagger-entity', '~> 0.7.0', group: [:development, :test], feature_category: :api
 gem 'grape-path-helpers', '~> 2.1', feature_category: :api
 gem 'gitlab-grape-openapi', '~> 0.8.0', feature_category: :api
 gem 'rack-cors', '~> 2.0.1', require: 'rack/cors', feature_category: :api
 
 # GraphQL API
 gem 'graphql', '~> 2.6.10', feature_category: :api
-gem 'graphql-docs', '~> 5.2.0', group: [:development, :test], feature_category: :api
 gem 'apollo_upload_server', '~> 2.1.6', feature_category: :api
 
 # IAM service gRPC client stubs
@@ -186,7 +187,7 @@ gem 'gitlab-topology-service-client', '~> 0.1',
   feature_category: :cell
 
 # Duo Workflow
-gem 'gitlab-duo-workflow-service-client', '~> 0.10',
+gem 'gitlab-duo-workflow-service-client', '~> 0.16',
   path: 'vendor/gems/gitlab-duo-workflow-service-client',
   feature_category: :duo_agent_platform
 
@@ -223,6 +224,13 @@ gem 'fog-local', '~> 0.8', feature_category: :shared # rubocop:todo Gemfile/Miss
 # https://github.com/aliyun/aliyun-oss-ruby-sdk/pull/93
 gem 'fog-aliyun', '~> 0.4', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'gitlab-fog-azure-rm', '~> 2.5.0', require: 'fog/azurerm', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+# Azure/Microsoft Entra credential acquisition, used for passwordless Redis
+# authentication. Required explicitly by the code that uses it.
+gem 'az-identity', '~> 0.1', require: false, feature_category: :redis
+
+# Rotating-token (cloud identity) Redis authentication: the credentials
+# provider registry plus the redis-client re-auth middleware.
+gem 'redis-cloud-auth', '~> 0.1', require: 'redis_cloud_auth', feature_category: :redis
 
 # for Google storage
 
@@ -233,7 +241,7 @@ gem 'google-cloud-storage', '~> 1.62.0', feature_category: :shared # rubocop:tod
 # We need >= 0.11.1 because that's when match_glob support is added to list_objects
 gem 'google-apis-core', '~> 0.18.0', '>= 0.18.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-compute_v1', '~> 0.154.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
-gem 'google-apis-container_v1', '~> 0.100.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'google-apis-container_v1', '~> 0.119.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-container_v1beta1', '~> 0.107.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-cloudbilling_v1', '~> 0.41.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-cloudresourcemanager_v1', '~> 0.45.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -280,7 +288,7 @@ gem 'asciidoctor-kroki', '~> 0.10.0', require: false, feature_category: :markdow
 gem 'rouge', '~> 5.0', feature_category: :markdown
 gem 'truncato', '~> 0.7.13', feature_category: :team_planning
 gem 'nokogiri', '~> 1.18', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
-gem 'gitlab-glfm-markdown', '~> 0.0.45', feature_category: :markdown
+gem 'gitlab-glfm-markdown', '~> 0.0.48', feature_category: :markdown
 gem 'tanuki_emoji', '~> 0.13', feature_category: :markdown
 gem 'unicode-emoji', '~> 4.0', feature_category: :markdown
 
@@ -391,7 +399,7 @@ gem 'fast_blank', '~> 1.0.1', feature_category: :shared # rubocop:todo Gemfile/M
 gem 'gitlab-chronic', '~> 0.10.5', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'gitlab_chronic_duration', '~> 0.12', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
-gem 'rack-proxy', '~> 0.7.7', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'rack-proxy', '~> 0.8.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 gem 'cssbundling-rails', '1.4.3', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'terser', '1.0.2', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -411,9 +419,9 @@ gem 'gitlab-license', '~> 2.6', feature_category: :plan_provisioning
 gem 'rack-attack', '~> 6.8.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # Sentry integration
-gem 'sentry-ruby', '~> 5.23.0', feature_category: :observability
-gem 'sentry-rails', '~> 5.23.0', feature_category: :observability
-gem 'sentry-sidekiq', '~> 5.23.0', feature_category: :observability
+gem 'sentry-ruby', '~> 5.23.0', feature_category: :scalability
+gem 'sentry-rails', '~> 5.23.0', feature_category: :scalability
+gem 'sentry-sidekiq', '~> 5.23.0', feature_category: :scalability
 
 # PostgreSQL query parsing
 #
@@ -439,15 +447,11 @@ gem 'premailer-rails', '~> 1.12.0', feature_category: :notifications
 # Mobile push notifications via APNs (GitLab mobile app prototype)
 gem 'apnotic', '~> 1.8', require: false, feature_category: :notifications
 
-gem 'gitlab-labkit', '~> 5.5.0', feature_category: :error_budgets
+gem 'gitlab-labkit', '~> 5.8.0', feature_category: :error_budgets
 gem 'thrift', '~> 0.22.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # I18n
-if next?
-  gem 'rails-i18n', '~> 8.0', feature_category: :internationalization
-else
-  gem 'rails-i18n', '~> 7.0', '>= 7.0.9', feature_category: :internationalization
-end
+gem 'rails-i18n', '~> 8.0', feature_category: :internationalization
 
 gem 'gettext_i18n_rails', '~> 1.13.0', feature_category: :internationalization
 gem 'gettext', '~> 3.5', '>= 3.5.1',
@@ -463,7 +467,7 @@ gem 'tty-prompt', '~> 0.23', require: false, feature_category: :shared # rubocop
 gem 'peek', '~> 1.1', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # Snowplow events trackin
-gem 'snowplow-tracker', '~> 0.8.0', feature_category: :product_analytics
+gem 'snowplow-tracker', '~> 0.8.0', feature_category: :application_instrumentation
 
 # Metrics
 gem 'webrick', '~> 1.9.0', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -487,33 +491,33 @@ gem "js-routes", "~> 2.3", feature_category: :organization
 # OpenTelemetry
 group :opentelemetry do
   # Core OpenTelemetry gems
-  gem 'opentelemetry-sdk', feature_category: :observability
-  gem 'opentelemetry-exporter-otlp', feature_category: :observability
+  gem 'opentelemetry-sdk', feature_category: :scalability
+  gem 'opentelemetry-exporter-otlp', feature_category: :scalability
 
   # OpenTelemetry gems selected from full set in `opentelemetry-instrumentation-all` metagem
-  gem 'opentelemetry-instrumentation-active_support', feature_category: :observability
-  gem 'opentelemetry-instrumentation-action_pack', feature_category: :observability
-  gem 'opentelemetry-instrumentation-active_job', feature_category: :observability
-  gem 'opentelemetry-instrumentation-active_record', feature_category: :observability
-  gem 'opentelemetry-instrumentation-action_view', feature_category: :observability
-  gem 'opentelemetry-instrumentation-aws_sdk', feature_category: :observability
-  gem 'opentelemetry-instrumentation-http', feature_category: :observability
-  gem 'opentelemetry-instrumentation-concurrent_ruby', feature_category: :observability
-  gem 'opentelemetry-instrumentation-ethon', feature_category: :observability
-  gem 'opentelemetry-instrumentation-excon', feature_category: :observability
-  gem 'opentelemetry-instrumentation-faraday', feature_category: :observability
+  gem 'opentelemetry-instrumentation-active_support', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-action_pack', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-active_job', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-active_record', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-action_view', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-aws_sdk', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-http', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-concurrent_ruby', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-ethon', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-excon', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-faraday', feature_category: :scalability
   # Floor 0.5.1 fixes Grape 3.1 instrumentation (PR #1969); cap <0.6 avoids
   # 0.6.0's stable HTTP semantic-convention default that can break dashboards/alerts.
-  gem 'opentelemetry-instrumentation-grape', '~> 0.5.1', feature_category: :observability
-  gem 'opentelemetry-instrumentation-graphql', feature_category: :observability
-  gem 'opentelemetry-instrumentation-http_client', feature_category: :observability
-  gem 'opentelemetry-instrumentation-net_http', feature_category: :observability
-  gem 'opentelemetry-instrumentation-pg', feature_category: :observability
-  gem 'opentelemetry-instrumentation-rack', feature_category: :observability
-  gem 'opentelemetry-instrumentation-rails', feature_category: :observability
-  gem 'opentelemetry-instrumentation-rake', feature_category: :observability
-  gem 'opentelemetry-instrumentation-redis', feature_category: :observability
-  gem 'opentelemetry-instrumentation-sidekiq', feature_category: :observability
+  gem 'opentelemetry-instrumentation-grape', '~> 0.5.1', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-graphql', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-http_client', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-net_http', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-pg', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-rack', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-rails', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-rake', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-redis', feature_category: :scalability
+  gem 'opentelemetry-instrumentation-sidekiq', feature_category: :scalability
 end
 
 gem 'warning', '~> 1.5.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -539,7 +543,7 @@ group :development do
 
   gem 'ruby-lsp-rspec', "~> 0.1.28", require: false, feature_category: :tooling
 
-  gem 'gdk-toogle', '~> 1.0', require: 'toogle', feature_category: :tooling
+  gem 'gdk-toogle', '~> 1.2', require: 'toogle', feature_category: :tooling
 
   gem 'grpc-tools', '~> 1.83.0', feature_category: :system_access
 
@@ -551,7 +555,7 @@ group :development do
 end
 
 group :development, :test do
-  gem 'bullet', '~> 8.0.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+  gem 'bullet', '~> 8.3.1', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'parser', '= 3.3.12.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'pry-byebug', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'pry-rails', '~> 0.3.9', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -560,18 +564,18 @@ group :development, :test do
   gem 'amazing_print', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
   gem 'database_cleaner-active_record', '~> 2.2.0', feature_category: :database
-  gem 'rspec-rails', '~> 7.1.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+  gem 'rspec-rails', '~> 8.1.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'factory_bot_rails', '~> 6.5.0', feature_category: :tooling
 
   # Prevent occasions where minitest is not bundled in packaged versions of ruby (see #3826)
-  gem 'minitest', '~> 5.11.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+  gem 'minitest', '~> 5.27.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
   gem 'spring', '~> 4.3.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'spring-commands-rspec', '~> 1.0.4', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
   gem 'gitlab-styles', '~> 14.1', feature_category: :tooling, require: false
   gem 'haml_lint', '~> 0.75', feature_category: :tooling, require: false
-  gem 'keela', '~> 0.5.0', feature_category: :tooling, require: false
+  gem 'keela', '~> 0.6.0', feature_category: :tooling, require: false
 
   # Benchmarking & profiling
   gem 'benchmark-ips', '~> 2.15.0', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -581,7 +585,7 @@ group :development, :test do
   gem 'knapsack', '~> 4.0.0', feature_category: :tooling
   gem 'gitlab-crystalball', '~> 1.1.3', require: false, feature_category: :tooling
   gem 'test_file_finder', '~> 0.3.1', feature_category: :tooling
-  gem 'gitlab-test-balancing', path: 'gems/gitlab-test-balancing', require: false, feature_category: :code_testing
+  gem 'gitlab-test-balancing', '~> 0.2.0', require: false, feature_category: :code_testing
 
   gem 'simple_po_parser', '~> 1.1.6', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
@@ -601,7 +605,7 @@ group :development, :test do
   gem 'yard', '~> 0.9', require: false, feature_category: :tooling
 
   # Gems required for Dangerfile
-  gem 'gitlab-dangerfiles', '~> 4.12.0', require: false, feature_category: :tooling
+  gem 'gitlab-dangerfiles', '~> 4.14.0', require: false, feature_category: :tooling
   gem 'danger', '~> 9.6', require: false, feature_category: :tooling
   gem 'danger-gitlab', '~> 10.0', require: false, feature_category: :tooling
 
@@ -609,9 +613,11 @@ group :development, :test do
   gem 'simplecov', '~> 1.3', require: false, feature_category: :tooling
   gem 'simplecov-lcov', '~> 0.8.0', require: false, feature_category: :tooling
   gem 'simplecov-cobertura', '~> 4.0', require: false, feature_category: :tooling
-  gem 'undercover', '~> 0.8.0', require: false, feature_category: :tooling
+  gem 'undercover', '~> 0.9.0', require: false, feature_category: :tooling
 
   # Gems required in various pipelines
+  gem 'gitlab', '~> 6.1', require: false, feature_category: :tooling
+  gem 'junit_merge', '~> 0.1.2', require: false, feature_category: :tooling
   gem 'gitlab-rspec', path: 'gems/gitlab-rspec', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'gitlab-rspec_flaky', path: 'gems/gitlab-rspec_flaky', feature_category: :tooling
 end
@@ -642,7 +648,7 @@ group :test do
   # Moved in `test` because https://gitlab.com/gitlab-org/gitlab/-/issues/217527
   gem 'derailed_benchmarks', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
-  gem 'gitlab_quality-test_tooling', '~> 3.22.1', require: false, feature_category: :tooling
+  gem 'gitlab_quality-test_tooling', '~> 3.23.1', require: false, feature_category: :tooling
 
   # Test execution result export
   gem 'gitlab-rspec-metrics-exporter', '~> 0.2.0', require: false, feature_category: :tooling
@@ -681,13 +687,13 @@ gem 'ssh_data', '~> 2.0', feature_category: :shared # rubocop:todo Gemfile/Missi
 gem 'spamcheck', '~> 1.3.0', feature_category: :insider_threat
 
 # Gitaly GRPC protocol definitions
-gem 'gitaly', '~> 19.4.0', feature_category: :gitaly
+gem 'gitaly', '~> 19.5.0', feature_category: :gitaly
 
 # KAS GRPC protocol definitions
 gem 'gitlab-kas-grpc', '~> 19.4.0-rc1', feature_category: :deployment_management
 
 # Knowledge Graph GRPC protocol definitions
-gem 'gitlab-orbit-proto', '~> 0.156.0', feature_category: :knowledge_graph
+gem 'gitlab-orbit-proto', '~> 1.2.1', feature_category: :knowledge_graph
 
 gem 'grpc', '~> 1.81.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
@@ -740,7 +746,7 @@ gem 'valid_email', '~> 0.1', feature_category: :shared # rubocop:todo Gemfile/Mi
 gem 'jsonb_accessor', '~> 1.4', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'json', '~> 2.21.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'json_schemer', '~> 2.4.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
-gem 'oj', '~> 3.17.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'oj', '~> 3.17.8', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'oj-introspect', '~> 0.9', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'multi_json', '~> 1.17.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'yajl-ruby', '~> 1.4.3', require: 'yajl', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -800,15 +806,15 @@ gem 'duo_api', '~> 1.3', feature_category: :system_access
 
 gem 'gitlab-sdk', '~> 0.3.0', feature_category: :application_instrumentation
 
-gem 'paper_trail', '~> 16.0', feature_category: :workspaces
+gem 'paper_trail', '~> 17.0', feature_category: :workspaces
 
 gem "i18n_data", "~> 0.13.1", feature_category: :system_access
 
 gem "gitlab-cloud-connector", "~> 1.54", require: 'gitlab/cloud_connector', feature_category: :plan_provisioning
 
-gem "gvltools", "~> 0.4.0", feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem "gvltools", "~> 0.5.0", feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
-gem 'gitlab_query_language', '~> 0.41.0', feature_category: :integrations
+gem 'gitlab_query_language', '~> 0.42.0', feature_category: :integrations
 
 # standard Gem, version increase to resolve vulnerabilities
 gem "zlib", "~> 3.2", ">= 3.2.3", feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/work_items/596593
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
index 22726453298d..196e9ab07c10 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
@@ -61,7 +61,7 @@ PATH
       json (~> 2.7)
       jwt (~> 2.5)
       logger (~> 1.5)
-      minitest (~> 5.11.0)
+      minitest (~> 5.27.0)
       mutex_m (~> 0.3)
       parallel (~> 1.19)
       pg (~> 1.6.1)
@@ -74,10 +74,15 @@ PATH
   remote: gems/gitlab-banzai
   specs:
     gitlab-banzai (0.1.0)
+      actionview (>= 7.2)
       activesupport (>= 7.2)
+      addressable (~> 2.8)
+      gitlab-diff (~> 0.1)
+      gitlab-utils (~> 0.1)
       html-pipeline (~> 2.14.3)
       nokogiri (~> 1.18)
       re2 (~> 2.15)
+      sanitize (~> 7.0)
 
 PATH
   remote: gems/gitlab-bitbucket-server
@@ -120,15 +125,23 @@ PATH
     gitlab-database-data_isolation (0.1.0)
       activerecord (>= 7)
 
+PATH
+  remote: gems/gitlab-declarative_enum
+  specs:
+    gitlab-declarative_enum (0.1.0)
+
 PATH
   remote: gems/gitlab-deploy-driver-argo-rollouts
   specs:
     gitlab-deploy-driver-argo-rollouts (0.7.0)
 
 PATH
-  remote: gems/gitlab-email_handler
+  remote: gems/gitlab-diff
   specs:
-    gitlab-email_handler (0.1.0)
+    gitlab-diff (0.1.0)
+      activesupport (>= 7.2)
+      diff_match_patch (~> 0.1.0)
+      gitlab-utils (~> 0.1)
 
 PATH
   remote: gems/gitlab-housekeeper
@@ -156,6 +169,17 @@ PATH
       activesupport (>= 7, < 9)
       gitlab-utils (~> 0.1)
 
+PATH
+  remote: gems/gitlab-platform-core
+  specs:
+    gitlab-platform-core (0.1.0)
+
+PATH
+  remote: gems/gitlab-platform-database
+  specs:
+    gitlab-platform-database (0.1.0)
+      activerecord (>= 7.2)
+
 PATH
   remote: gems/gitlab-policy-store
   specs:
@@ -198,11 +222,6 @@ PATH
       diffy
       pg_query
 
-PATH
-  remote: gems/gitlab-test-balancing
-  specs:
-    gitlab-test-balancing (0.1.0)
-
 PATH
   remote: gems/gitlab-utils
   specs:
@@ -215,6 +234,7 @@ PATH
       nokogiri (~> 1.0)
       oj (~> 3.17, >= 3.17.3)
       rake (~> 13.0)
+      re2 (~> 2.15)
       toml-rb (~> 4.1)
       yajl-ruby (~> 1.4)
 
@@ -253,7 +273,7 @@ PATH
 PATH
   remote: vendor/gems/gitlab-duo-workflow-service-client
   specs:
-    gitlab-duo-workflow-service-client (0.13)
+    gitlab-duo-workflow-service-client (0.16)
       grpc
 
 PATH
@@ -334,68 +354,65 @@ GEM
       base64 (~> 0.2)
       faraday (>= 1.0, < 3.0.0)
       faraday-retry (>= 1.0, < 3.0.0)
-    actioncable (7.2.3.1)
-      actionpack (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
+    actioncable (8.0.5.2)
+      actionpack (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       nio4r (~> 2.0)
       websocket-driver (>= 0.6.1)
       zeitwerk (~> 2.6)
-    actionmailbox (7.2.3.1)
-      actionpack (= 7.2.3.1)
-      activejob (= 7.2.3.1)
-      activerecord (= 7.2.3.1)
-      activestorage (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
+    actionmailbox (8.0.5.2)
+      actionpack (= 8.0.5.2)
+      activejob (= 8.0.5.2)
+      activerecord (= 8.0.5.2)
+      activestorage (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       mail (>= 2.8.0)
-    actionmailer (7.2.3.1)
-      actionpack (= 7.2.3.1)
-      actionview (= 7.2.3.1)
-      activejob (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
+    actionmailer (8.0.5.2)
+      actionpack (= 8.0.5.2)
+      actionview (= 8.0.5.2)
+      activejob (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       mail (>= 2.8.0)
       rails-dom-testing (~> 2.2)
-    actionpack (7.2.3.1)
-      actionview (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
-      cgi
+    actionpack (8.0.5.2)
+      actionview (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       nokogiri (>= 1.8.5)
-      racc
-      rack (>= 2.2.4, < 3.3)
+      rack (>= 2.2.4)
       rack-session (>= 1.0.1)
       rack-test (>= 0.6.3)
       rails-dom-testing (~> 2.2)
       rails-html-sanitizer (~> 1.6)
       useragent (~> 0.16)
-    actiontext (7.2.3.1)
-      actionpack (= 7.2.3.1)
-      activerecord (= 7.2.3.1)
-      activestorage (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
+    actiontext (8.0.5.2)
+      actionpack (= 8.0.5.2)
+      activerecord (= 8.0.5.2)
+      activestorage (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       globalid (>= 0.6.0)
       nokogiri (>= 1.8.5)
-    actionview (7.2.3.1)
-      activesupport (= 7.2.3.1)
+    actionview (8.0.5.2)
+      activesupport (= 8.0.5.2)
       builder (~> 3.1)
-      cgi
       erubi (~> 1.11)
       rails-dom-testing (~> 2.2)
-      rails-html-sanitizer (~> 1.6)
-    activejob (7.2.3.1)
-      activesupport (= 7.2.3.1)
+      rails-html-sanitizer (~> 1.6, >= 1.7.2)
+    activejob (8.0.5.2)
+      activesupport (= 8.0.5.2)
       globalid (>= 0.3.6)
-    activemodel (7.2.3.1)
-      activesupport (= 7.2.3.1)
-    activerecord (7.2.3.1)
-      activemodel (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
+    activemodel (8.0.5.2)
+      activesupport (= 8.0.5.2)
+    activerecord (8.0.5.2)
+      activemodel (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       timeout (>= 0.4.0)
-    activestorage (7.2.3.1)
-      actionpack (= 7.2.3.1)
-      activejob (= 7.2.3.1)
-      activerecord (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
+    activestorage (8.0.5.2)
+      actionpack (= 8.0.5.2)
+      activejob (= 8.0.5.2)
+      activerecord (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       marcel (~> 1.0)
-    activesupport (7.2.3.1)
+    activesupport (8.0.5.2)
       base64
       benchmark (>= 0.3)
       bigdecimal
@@ -404,9 +421,10 @@ GEM
       drb
       i18n (>= 1.6, < 2)
       logger (>= 1.4.2)
-      minitest (>= 5.1, < 6)
+      minitest (>= 5.1)
       securerandom (>= 0.3)
       tzinfo (~> 2.0, >= 2.0.5)
+      uri (>= 0.13.1)
     addressable (2.9.0)
       public_suffix (>= 2.0.2, < 8.0)
     aes_key_wrap (1.1.0)
@@ -489,6 +507,9 @@ GEM
       dumb_delegator
     axe-core-rspec (4.12.0)
       axe-core-api (= 4.12.0)
+    az-identity (0.1.0)
+      base64
+      faraday (~> 2.0)
     babosa (2.0.0)
     backport (1.2.0)
     base32 (0.3.4)
@@ -508,11 +529,11 @@ GEM
     bindata (2.5.1)
     binding_of_caller (1.0.0)
       debug_inspector (>= 0.0.1)
-    bootsnap (1.26.0)
+    bootsnap (1.26.1)
       msgpack (~> 1.5)
     browser (5.3.1)
     builder (3.3.0)
-    bullet (8.0.8)
+    bullet (8.3.1)
       activesupport (>= 3.0.0)
       uniform_notifier (~> 1.11)
     byebug (12.0.0)
@@ -584,7 +605,7 @@ GEM
     crack (1.0.1)
       bigdecimal
       rexml
-    crass (1.0.6)
+    crass (1.0.8)
     creole (0.5.0)
     cronex (0.15.0)
       tzinfo
@@ -624,7 +645,7 @@ GEM
       reline (>= 0.3.8)
     debug_inspector (1.1.0)
     declarative (0.0.20)
-    declarative_policy (2.2.0)
+    declarative_policy (2.3.0)
     derailed_benchmarks (2.2.1)
       base64
       benchmark-ips (~> 2)
@@ -665,7 +686,7 @@ GEM
       rake (>= 12.0.0, < 14.0.0)
     domain_name (0.5.20190701)
       unf (>= 0.0.5, < 1.0.0)
-    doorkeeper (5.9.3)
+    doorkeeper (5.9.9)
       railties (>= 5)
     doorkeeper-device_authorization_grant (1.0.3)
       doorkeeper (~> 5.5)
@@ -724,19 +745,16 @@ GEM
     encryptor (3.0.0)
     erb (6.0.4)
     erubi (1.13.1)
-    escape_utils (1.3.0)
     et-orbi (1.2.11)
       tzinfo
     ethon (0.16.0)
       ffi (>= 1.15.0)
-    excon (1.3.0)
+    excon (1.8.0)
       logger
     execjs (2.8.1)
     expgen (0.1.1)
       parslet
     expression_parser (0.9.0)
-    extended-markdown-filter (0.7.0)
-      html-pipeline (~> 2.9)
     factory_bot (6.5.0)
       activesupport (>= 5.0.0)
     factory_bot_rails (6.5.1)
@@ -850,10 +868,9 @@ GEM
       googleapis-common-protos-types (~> 1.15)
       googleauth (~> 1.12)
       grpc (~> 1.66)
-    gdk-toogle (1.0.2)
+    gdk-toogle (1.2.1)
       haml
       rails (>= 7.0.4.2)
-    gemoji (3.0.1)
     get_process_mem (0.2.7)
       ffi (~> 1.0)
     gettext (3.5.2)
@@ -867,7 +884,7 @@ GEM
     git (1.19.1)
       addressable (~> 2.8)
       rchardet (~> 1.8)
-    gitaly (19.4.2)
+    gitaly (19.5.2)
       grpc (~> 1.0)
     gitlab (6.1.0)
       base64
@@ -881,10 +898,11 @@ GEM
     gitlab-crystalball (1.1.3)
       git (< 4)
       ostruct (< 1)
-    gitlab-dangerfiles (4.12.0)
+    gitlab-dangerfiles (4.14.0)
       danger (>= 9.3.0)
       danger-gitlab (>= 8.0.0)
       rake (~> 13.0)
+    gitlab-email_handler (0.1.0)
     gitlab-experiment (2.0.0)
       activesupport (>= 3.0)
       request_store (>= 1.0)
@@ -898,30 +916,30 @@ GEM
       mime-types
       net-http-persistent (~> 4.0)
       nokogiri (~> 1, >= 1.10.8)
-    gitlab-glaz (2.1.0)
+    gitlab-glaz (2.2.0)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (2.1.0-aarch64-linux-gnu)
+    gitlab-glaz (2.2.0-aarch64-linux-gnu)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (2.1.0-arm64-darwin)
+    gitlab-glaz (2.2.0-arm64-darwin)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (2.1.0-x86_64-darwin)
+    gitlab-glaz (2.2.0-x86_64-darwin)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (2.1.0-x86_64-linux-gnu)
+    gitlab-glaz (2.2.0-x86_64-linux-gnu)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.45)
+    gitlab-glfm-markdown (0.0.48)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.45-aarch64-linux-gnu)
+    gitlab-glfm-markdown (0.0.48-aarch64-linux-gnu)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.45-arm64-darwin)
+    gitlab-glfm-markdown (0.0.48-arm64-darwin)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.45-x86_64-darwin)
+    gitlab-glfm-markdown (0.0.48-x86_64-darwin)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.45-x86_64-linux-gnu)
+    gitlab-glfm-markdown (0.0.48-x86_64-linux-gnu)
       rb_sys (~> 0.9.128)
     gitlab-grape-openapi (0.8.0)
       grape (>= 2.4, < 3.3)
@@ -930,7 +948,7 @@ GEM
     gitlab-kas-grpc (19.4.0.pre.rc1)
       google-protobuf (>= 3.25, < 5.0)
       grpc (~> 1.81)
-    gitlab-labkit (5.5.0)
+    gitlab-labkit (5.8.0)
       actionpack (>= 5.0.0, < 8.2.0)
       activesupport (>= 5.0.0, < 8.2.0)
       google-protobuf (>= 3.25, < 5.0)
@@ -961,7 +979,7 @@ GEM
       wikicloth (= 0.8.1)
     gitlab-net-dns (0.15.0)
       logger
-    gitlab-orbit-proto (0.156.0)
+    gitlab-orbit-proto (1.2.1)
       grpc (~> 1.0)
     gitlab-rspec-metrics-exporter (0.2.0)
       logger (>= 1.4, < 2.0)
@@ -970,7 +988,7 @@ GEM
       activesupport (>= 5.2.0)
       rake (~> 13.0)
       snowplow-tracker (~> 0.8.0)
-    gitlab-secret_detection (0.46.0)
+    gitlab-secret_detection (0.47.0)
       grpc (>= 1.63.0, < 2)
       grpc_reflection (~> 0.1)
       parallel (~> 1)
@@ -991,6 +1009,7 @@ GEM
       rubocop-rails (= 2.29.1)
       rubocop-rspec (= 3.4.0)
       rubocop-rspec_rails (= 2.30.0)
+    gitlab-test-balancing (0.2.0)
     gitlab_chronic_duration (0.12.0)
       numerizer (~> 0.2)
     gitlab_omniauth-ldap (2.3.0)
@@ -998,7 +1017,7 @@ GEM
       omniauth (>= 1.3, < 3)
       pyu-ruby-sasl (>= 0.0.3.3, < 0.1)
       rubyntlm (~> 0.5)
-    gitlab_quality-test_tooling (3.22.1)
+    gitlab_quality-test_tooling (3.23.1)
       activesupport (>= 7.0)
       amatch (~> 0.4.1)
       csv (~> 3.0)
@@ -1012,15 +1031,15 @@ GEM
       rspec-parameterized (>= 1.0, < 3.0)
       table_print (= 1.5.7)
       zeitwerk (>= 2, < 3)
-    gitlab_query_language (0.41.0)
+    gitlab_query_language (0.42.0)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.41.0-aarch64-linux-gnu)
+    gitlab_query_language (0.42.0-aarch64-linux-gnu)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.41.0-arm64-darwin)
+    gitlab_query_language (0.42.0-arm64-darwin)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.41.0-x86_64-darwin)
+    gitlab_query_language (0.42.0-x86_64-darwin)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.41.0-x86_64-linux-gnu)
+    gitlab_query_language (0.42.0-x86_64-linux-gnu)
       rb_sys (~> 0.9.91)
     globalid (1.1.0)
       activesupport (>= 5.0)
@@ -1037,7 +1056,7 @@ GEM
       google-apis-core (>= 0.15.0, < 2.a)
     google-apis-compute_v1 (0.154.0)
       google-apis-core (>= 0.15.0, < 2.a)
-    google-apis-container_v1 (0.100.0)
+    google-apis-container_v1 (0.119.0)
       google-apis-core (>= 0.15.0, < 2.a)
     google-apis-container_v1beta1 (0.107.0)
       google-apis-core (>= 0.15.0, < 2.a)
@@ -1086,7 +1105,7 @@ GEM
     google-cloud-location (0.6.0)
       gapic-common (>= 0.20.0, < 2.a)
       google-cloud-errors (~> 1.0)
-    google-cloud-storage (1.62.0)
+    google-cloud-storage (1.62.1)
       addressable (~> 2.8)
       digest-crc (~> 0.4)
       google-apis-core (>= 0.18, < 2)
@@ -1150,29 +1169,15 @@ GEM
       grape (>= 2.0, < 4)
       rake (> 12)
       ruby2_keywords (~> 0.0.2)
-    grape-swagger (2.1.4)
-      grape (>= 1.7, < 4.0)
-    grape-swagger-entity (0.7.1)
-      grape-entity (~> 1)
-      grape-swagger (~> 2)
-    grape_logging (3.0.0)
+    grape_logging (3.0.1)
       grape (>= 2.4.0)
       rack
+      zeitwerk
     graphlyte (1.0.0)
     graphql (2.6.10)
       base64
       fiber-storage
       logger
-    graphql-docs (5.2.0)
-      commonmarker (~> 0.23, >= 0.23.6)
-      escape_utils (~> 1.2)
-      extended-markdown-filter (~> 0.4)
-      gemoji (~> 3.0)
-      graphql (~> 2.0)
-      html-pipeline (~> 2.14, >= 2.14.3)
-      logger (~> 1.6)
-      ostruct (~> 0.6)
-      sass-embedded (~> 1.58)
     grpc (1.81.1)
       google-protobuf (>= 3.25, < 5.0)
       googleapis-common-protos-types (~> 1.0)
@@ -1214,7 +1219,7 @@ GEM
       guard (~> 2.1)
       guard-compat (~> 1.1)
       rspec (>= 2.99.0, < 4.0)
-    gvltools (0.4.0)
+    gvltools (0.5.0)
     haml (5.2.2)
       temple (>= 0.8.0)
       tilt
@@ -1262,14 +1267,12 @@ GEM
     i18n (1.14.8)
       concurrent-ruby (~> 1.0)
     i18n_data (0.13.1)
-    icalendar (2.12.4)
+    icalendar (2.12.5)
       base64
       ice_cube (~> 0.16)
       logger
       ostruct
     ice_cube (0.16.4)
-    imagen (0.2.0)
-      parser (>= 2.5, != 2.5.1.1)
     invisible_captcha (2.3.0)
       rails (>= 5.2)
     io-console (0.8.2)
@@ -1317,6 +1320,8 @@ GEM
       pg (>= 0.18.1)
     jsonpath (1.1.2)
       multi_json
+    junit_merge (0.1.2)
+      nokogiri (>= 1.5, < 2.0)
     jwt (2.10.3)
       base64
     kaminari (1.2.2)
@@ -1331,8 +1336,8 @@ GEM
       activerecord
       kaminari-core (= 1.2.2)
     kaminari-core (1.2.2)
-    keela (0.5.0)
-      parallel (~> 1.20)
+    keela (0.6.0)
+      parallel (>= 1.20, < 3)
       rainbow (~> 3.0)
       ruby-progressbar (~> 1.11)
       toon-ruby (~> 0.1)
@@ -1387,9 +1392,9 @@ GEM
       activesupport (>= 4)
       railties (>= 4)
       request_store (~> 1.0)
-    loofah (2.25.2)
+    loofah (2.25.3)
       crass (~> 1.0.2)
-      nokogiri (>= 1.12.0)
+      nokogiri (>= 1.19.5)
     lookbook (2.3.15)
       activemodel
       css_parser
@@ -1421,7 +1426,7 @@ GEM
     mini_magick (4.13.2)
     mini_mime (1.1.5)
     mini_portile2 (2.8.9)
-    minitest (5.11.3)
+    minitest (5.27.0)
     mixlib-cli (2.1.8)
     mixlib-config (3.0.27)
       tomlrb
@@ -1434,8 +1439,7 @@ GEM
     multi_json (1.17.0)
     multi_xml (0.6.0)
     multipart-post (2.2.3)
-    mustermann (3.0.4)
-      ruby2_keywords (~> 0.0.1)
+    mustermann (4.0.1)
     mustermann-grape (1.1.0)
       mustermann (>= 1.0.0)
     mutex_m (0.3.0)
@@ -1472,16 +1476,16 @@ GEM
     netrc (0.11.0)
     nio4r (2.7.5)
     nkf (0.2.0)
-    nokogiri (1.19.4)
+    nokogiri (1.19.7)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
-    nokogiri (1.19.4-aarch64-linux-gnu)
+    nokogiri (1.19.7-aarch64-linux-gnu)
       racc (~> 1.4)
-    nokogiri (1.19.4-arm64-darwin)
+    nokogiri (1.19.7-arm64-darwin)
       racc (~> 1.4)
-    nokogiri (1.19.4-x86_64-darwin)
+    nokogiri (1.19.7-x86_64-darwin)
       racc (~> 1.4)
-    nokogiri (1.19.4-x86_64-linux-gnu)
+    nokogiri (1.19.7-x86_64-linux-gnu)
       racc (~> 1.4)
     notiffany (0.1.3)
       nenv (~> 0.1)
@@ -1790,8 +1794,8 @@ GEM
       diff-lcs (~> 1.5)
       expgen (~> 0.1)
       rainbow (~> 3.1.1)
-    paper_trail (16.0.0)
-      activerecord (>= 6.1)
+    paper_trail (17.0.0)
+      activerecord (>= 7.1)
       request_store (~> 1.4)
     parallel (1.28.0)
     parlour (9.1.2)
@@ -1889,12 +1893,12 @@ GEM
     pyu-ruby-sasl (0.0.3.3)
     raabro (1.4.0)
     racc (1.8.1)
-    rack (2.2.23)
+    rack (2.2.25)
     rack-attack (6.8.0)
       rack (>= 1.0, < 4)
     rack-cors (2.0.2)
       rack (>= 2.0.0)
-    rack-oauth2 (2.2.1)
+    rack-oauth2 (2.3.0)
       activesupport
       attr_required
       faraday (~> 2.0)
@@ -1903,7 +1907,7 @@ GEM
       rack (>= 2.1.0)
     rack-protection (2.2.2)
       rack
-    rack-proxy (0.7.7)
+    rack-proxy (0.8.3)
       rack
     rack-session (1.0.2)
       rack (< 3)
@@ -1913,20 +1917,20 @@ GEM
     rackup (1.0.1)
       rack (< 3)
       webrick
-    rails (7.2.3.1)
-      actioncable (= 7.2.3.1)
-      actionmailbox (= 7.2.3.1)
-      actionmailer (= 7.2.3.1)
-      actionpack (= 7.2.3.1)
-      actiontext (= 7.2.3.1)
-      actionview (= 7.2.3.1)
-      activejob (= 7.2.3.1)
-      activemodel (= 7.2.3.1)
-      activerecord (= 7.2.3.1)
-      activestorage (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
+    rails (8.0.5.2)
+      actioncable (= 8.0.5.2)
+      actionmailbox (= 8.0.5.2)
+      actionmailer (= 8.0.5.2)
+      actionpack (= 8.0.5.2)
+      actiontext (= 8.0.5.2)
+      actionview (= 8.0.5.2)
+      activejob (= 8.0.5.2)
+      activemodel (= 8.0.5.2)
+      activerecord (= 8.0.5.2)
+      activestorage (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       bundler (>= 1.15.0)
-      railties (= 7.2.3.1)
+      railties (= 8.0.5.2)
     rails-controller-testing (1.0.5)
       actionpack (>= 5.0.1.rc1)
       actionview (>= 5.0.1.rc1)
@@ -1935,16 +1939,15 @@ GEM
       activesupport (>= 5.0.0)
       minitest
       nokogiri (>= 1.6)
-    rails-html-sanitizer (1.7.0)
-      loofah (~> 2.25)
+    rails-html-sanitizer (1.7.2)
+      loofah (~> 2.25, >= 2.25.3)
       nokogiri (>= 1.15.7, != 1.16.7, != 1.16.6, != 1.16.5, != 1.16.4, != 1.16.3, != 1.16.2, != 1.16.1, != 1.16.0.rc1, != 1.16.0)
-    rails-i18n (7.0.10)
+    rails-i18n (8.1.0)
       i18n (>= 0.7, < 2)
-      railties (>= 6.0.0, < 8)
-    railties (7.2.3.1)
-      actionpack (= 7.2.3.1)
-      activesupport (= 7.2.3.1)
-      cgi
+      railties (>= 8.0.0, < 9)
+    railties (8.0.5.2)
+      actionpack (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       irb (~> 1.13)
       rackup (>= 1.0.0)
       rake (>= 12.2)
@@ -1991,6 +1994,9 @@ GEM
       redis-store (>= 1.1.0, < 2)
     redis-client (0.30.1)
       connection_pool
+    redis-cloud-auth (0.1.1)
+      logger
+      redis-client (>= 0.14)
     redis-cluster-client (0.17.1)
       redis-client (~> 0.28)
     redis-clustering (5.4.1)
@@ -2037,7 +2043,7 @@ GEM
       chunky_png (~> 1.0)
       rqrcode_core (~> 1.0)
     rqrcode_core (1.2.0)
-    rspec (3.13.0)
+    rspec (3.13.2)
       rspec-core (~> 3.13.0)
       rspec-expectations (~> 3.13.0)
       rspec-mocks (~> 3.13.0)
@@ -2046,12 +2052,12 @@ GEM
       benchmark-perf (~> 0.6)
       benchmark-trend (~> 0.4)
       rspec (>= 3.0)
-    rspec-core (3.13.1)
+    rspec-core (3.13.7)
       rspec-support (~> 3.13.0)
-    rspec-expectations (3.13.3)
+    rspec-expectations (3.13.6)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.13.0)
-    rspec-mocks (3.13.2)
+    rspec-mocks (3.13.9)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.13.0)
     rspec-parameterized (1.0.2)
@@ -2065,15 +2071,15 @@ GEM
     rspec-parameterized-table_syntax (1.0.0)
       binding_of_caller
       rspec-parameterized-core (< 2)
-    rspec-rails (7.1.1)
-      actionpack (>= 7.0)
-      activesupport (>= 7.0)
-      railties (>= 7.0)
-      rspec-core (~> 3.13)
-      rspec-expectations (~> 3.13)
-      rspec-mocks (~> 3.13)
-      rspec-support (~> 3.13)
-    rspec-support (3.13.1)
+    rspec-rails (8.1.0)
+      actionpack (>= 7.2)
+      activesupport (>= 7.2)
+      railties (>= 7.2)
+      rspec-core (>= 3.13.0, < 5.0.0)
+      rspec-expectations (>= 3.13.0, < 5.0.0)
+      rspec-mocks (>= 3.13.0, < 5.0.0)
+      rspec-support (>= 3.13.0, < 5.0.0)
+    rspec-support (3.13.8)
     rspec_junit_formatter (0.6.0)
       rspec-core (>= 2, < 4, != 2.12.0)
     rspec_profiling (0.0.9)
@@ -2135,22 +2141,9 @@ GEM
     rugged (1.9.6)
     safety_net_attestation (0.5.0)
       jwt (>= 2.0, < 4.0)
-    sanitize (7.0.0)
-      crass (~> 1.0.2)
+    sanitize (7.0.1)
+      crass (~> 1.0.8)
       nokogiri (>= 1.16.8)
-    sass-embedded (1.77.5)
-      google-protobuf (>= 3.25, < 5.0)
-      rake (>= 13)
-    sass-embedded (1.77.5-aarch64-linux-gnu)
-      google-protobuf (>= 3.25, < 5.0)
-    sass-embedded (1.77.5-arm64-darwin)
-      google-protobuf (>= 3.25, < 5.0)
-    sass-embedded (1.77.5-x86-linux-gnu)
-      google-protobuf (>= 3.25, < 5.0)
-    sass-embedded (1.77.5-x86_64-darwin)
-      google-protobuf (>= 3.25, < 5.0)
-    sass-embedded (1.77.5-x86_64-linux-gnu)
-      google-protobuf (>= 3.25, < 5.0)
     sawyer (0.9.2)
       addressable (>= 2.3.5)
       faraday (>= 0.17.3, < 3)
@@ -2194,7 +2187,7 @@ GEM
       jwt (>= 1.5, < 3.0)
       multi_json (~> 1.10)
     simple_po_parser (1.1.6)
-    simplecov (1.3.0)
+    simplecov (1.3.2)
     simplecov-cobertura (4.0.0)
       rexml
       simplecov (~> 1.0)
@@ -2312,7 +2305,7 @@ GEM
     timfel-krb5-auth (0.8.3)
     tins (1.31.1)
       sync
-    toml-rb (4.2.1)
+    toml-rb (4.2.2)
       citrus (~> 3.0, > 3.0)
       racc (~> 1.7)
     tomlrb (1.3.0)
@@ -2359,15 +2352,15 @@ GEM
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
     uber (0.1.0)
-    undercover (0.8.5)
+    undercover (0.9.0)
       base64
       benchmark
-      bigdecimal
-      imagen (>= 0.2.0)
+      erubi (>= 1.13)
+      prism (>= 1.8, < 3)
       rainbow (>= 2.1, < 4.0)
       rugged (>= 0.27, < 1.10)
-      simplecov
-      simplecov_json_formatter
+      simplecov (>= 1.0)
+      simplecov_json_formatter (~> 0.1)
     unf (0.1.4)
       unf_ext
     unf_ext (0.0.8.2)
@@ -2488,6 +2481,7 @@ DEPENDENCIES
   aws-sdk-core (~> 3.254.0)
   aws-sdk-s3 (~> 1.229.0)
   axe-core-rspec (~> 4.12.0)
+  az-identity (~> 0.1)
   babosa (~> 2.0)
   base32 (~> 0.3.0)
   base64 (~> 0.2.0)
@@ -2498,7 +2492,7 @@ DEPENDENCIES
   benchmark-swap (~> 0.2)
   bootsnap (~> 1.26.0)
   browser (~> 5.3.1)
-  bullet (~> 8.0.0)
+  bullet (~> 8.3.1)
   capybara (~> 3.40)
   capybara-screenshot (~> 1.0.26)
   carrierwave (~> 1.3)
@@ -2519,7 +2513,7 @@ DEPENDENCIES
   danger-gitlab (~> 10.0)
   database_cleaner-active_record (~> 2.2.0)
   debug (~> 1.11.0)
-  declarative_policy (~> 2.2.0)
+  declarative_policy (~> 2.3.0)
   derailed_benchmarks
   devfile (~> 0.5.5)
   device_detector
@@ -2558,11 +2552,12 @@ DEPENDENCIES
   fog-google (~> 1.29.0)
   fog-local (~> 0.8)
   fugit (= 1.11.2)
-  gdk-toogle (~> 1.0)
+  gdk-toogle (~> 1.2)
   gettext (~> 3.5, >= 3.5.1)
   gettext_i18n_rails (~> 1.13.0)
   git (~> 1.8)
-  gitaly (~> 19.4.0)
+  gitaly (~> 19.5.0)
+  gitlab (~> 6.1)
   gitlab-active-context!
   gitlab-backup-cli!
   gitlab-banzai!
@@ -2574,27 +2569,31 @@ DEPENDENCIES
   gitlab-cloud-connector (~> 1.54)
   gitlab-configs!
   gitlab-crystalball (~> 1.1.3)
-  gitlab-dangerfiles (~> 4.12.0)
+  gitlab-dangerfiles (~> 4.14.0)
   gitlab-database-data_isolation!
+  gitlab-declarative_enum!
   gitlab-deploy-driver-argo-rollouts!
-  gitlab-duo-workflow-service-client (~> 0.10)!
-  gitlab-email_handler!
+  gitlab-diff!
+  gitlab-duo-workflow-service-client (~> 0.16)!
+  gitlab-email_handler (~> 0.1.0)
   gitlab-experiment (~> 2.0.0)
   gitlab-fog-azure-rm (~> 2.5.0)
-  gitlab-glaz (~> 2.1.0)
-  gitlab-glfm-markdown (~> 0.0.45)
+  gitlab-glaz (~> 2.2.0)
+  gitlab-glfm-markdown (~> 0.0.48)
   gitlab-grape-openapi (~> 0.8.0)
   gitlab-housekeeper!
   gitlab-http!
   gitlab-iam-grpc!
   gitlab-kas-grpc (~> 19.4.0.pre.rc1)
-  gitlab-labkit (~> 5.5.0)
+  gitlab-labkit (~> 5.8.0)
   gitlab-license (~> 2.6)
   gitlab-mail_room (~> 1.1.0)
   gitlab-markup (~> 2.2.0)
   gitlab-mfe!
   gitlab-net-dns (~> 0.15.0)
-  gitlab-orbit-proto (~> 0.156.0)
+  gitlab-orbit-proto (~> 1.2.1)
+  gitlab-platform-core!
+  gitlab-platform-database!
   gitlab-policy-store!
   gitlab-rspec!
   gitlab-rspec-metrics-exporter (~> 0.2.0)
@@ -2607,19 +2606,19 @@ DEPENDENCIES
   gitlab-security_report_schemas (= 0.2.1.min15.0.0.max15.2.4)
   gitlab-sidekiq-fetcher!
   gitlab-styles (~> 14.1)
-  gitlab-test-balancing!
+  gitlab-test-balancing (~> 0.2.0)
   gitlab-topology-service-client (~> 0.1)!
   gitlab-utils!
   gitlab_chronic_duration (~> 0.12)
   gitlab_omniauth-ldap (~> 2.3.0)
-  gitlab_quality-test_tooling (~> 3.22.1)
-  gitlab_query_language (~> 0.41.0)
+  gitlab_quality-test_tooling (~> 3.23.1)
+  gitlab_query_language (~> 0.42.0)
   gon (~> 6.6.0)
   google-apis-androidpublisher_v3 (~> 0.107.0)
   google-apis-cloudbilling_v1 (~> 0.41.0)
   google-apis-cloudresourcemanager_v1 (~> 0.45.0)
   google-apis-compute_v1 (~> 0.154.0)
-  google-apis-container_v1 (~> 0.100.0)
+  google-apis-container_v1 (~> 0.119.0)
   google-apis-container_v1beta1 (~> 0.107.0)
   google-apis-core (~> 0.18.0, >= 0.18.0)
   google-apis-iam_v1 (~> 0.79.0)
@@ -2635,17 +2634,14 @@ DEPENDENCIES
   grape (~> 3.2)
   grape-entity (~> 1.1.0)
   grape-path-helpers (~> 2.1)
-  grape-swagger (~> 2.1.4)
-  grape-swagger-entity (~> 0.7.0)
   grape_logging (~> 3.0)
   graphlyte (~> 1.0.0)
   graphql (~> 2.6.10)
-  graphql-docs (~> 5.2.0)
   grpc (~> 1.81.0)
   grpc-tools (~> 1.83.0)
   gssapi (~> 1.3.1)
   guard-rspec
-  gvltools (~> 0.4.0)
+  gvltools (~> 0.5.0)
   haml_lint (~> 0.75)
   hamlit (~> 3.0.0)
   hashdiff (~> 1.2.0)
@@ -2666,9 +2662,10 @@ DEPENDENCIES
   json (~> 2.21.0)
   json_schemer (~> 2.4.0)
   jsonb_accessor (~> 1.4)
+  junit_merge (~> 0.1.2)
   jwt (~> 2.10.3)
   kaminari (~> 1.2.2)
-  keela (~> 0.5.0)
+  keela (~> 0.6.0)
   knapsack (~> 4.0.0)
   kramdown (~> 2.5.0)
   kubeclient (~> 4.12.0)
@@ -2689,7 +2686,7 @@ DEPENDENCIES
   memory_profiler (~> 1.0)
   microsoft_graph_mailer (~> 0.1.0)!
   mini_magick (~> 4.12)
-  minitest (~> 5.11.0)
+  minitest (~> 5.27.0)
   multi_json (~> 1.17.0)
   nats-pure (~> 2.5.0)
   net-http (= 0.6.0)
@@ -2701,7 +2698,7 @@ DEPENDENCIES
   oauth2 (~> 2.0)
   octokit (~> 9.0)
   ohai (~> 19.1.16)
-  oj (~> 3.17.0)
+  oj (~> 3.17.8)
   oj-introspect (~> 0.9)
   omniauth (~> 2.1.0)
   omniauth-alicloud (~> 3.0.0)
@@ -2745,7 +2742,7 @@ DEPENDENCIES
   org-ruby (~> 0.9.12)
   os (~> 1.1, >= 1.1.4)
   pact (~> 1.64)
-  paper_trail (~> 16.0)
+  paper_trail (~> 17.0)
   parallel (~> 1.19)
   parser (= 3.3.12.0)
   parslet (~> 1.8)
@@ -2764,12 +2761,12 @@ DEPENDENCIES
   rack (~> 2.2.9)
   rack-attack (~> 6.8.0)
   rack-cors (~> 2.0.1)
-  rack-oauth2 (~> 2.2.1)
-  rack-proxy (~> 0.7.7)
+  rack-oauth2 (~> 2.3.0)
+  rack-proxy (~> 0.8.0)
   rack-timeout (~> 0.7.0)
-  rails (~> 7.2.3)
+  rails (~> 8.0.0)
   rails-controller-testing
-  rails-i18n (~> 7.0, >= 7.0.9)
+  rails-i18n (~> 8.0)
   rainbow (~> 3.0)
   rbtrace (~> 0.4)
   re2 (~> 2.15)
@@ -2777,6 +2774,7 @@ DEPENDENCIES
   redis (~> 5.4.1)
   redis-actionpack (~> 5.5.0)
   redis-client (~> 0.25)
+  redis-cloud-auth (~> 0.1)
   redis-cluster-client (~> 0.13, >= 0.17.1)
   redis-clustering (~> 5.4.0)
   request_store (~> 1.7.0)
@@ -2788,7 +2786,7 @@ DEPENDENCIES
   rqrcode (~> 2.2)
   rspec-benchmark (~> 0.6.0)
   rspec-parameterized (~> 1.0, >= 1.0.2)
-  rspec-rails (~> 7.1.0)
+  rspec-rails (~> 8.1.0)
   rspec_junit_formatter
   rspec_profiling (~> 0.0.9)
   rubocop
@@ -2842,7 +2840,7 @@ DEPENDENCIES
   truncato (~> 0.7.13)
   tty-prompt (~> 0.23)
   typhoeus (~> 1.4.0)
-  undercover (~> 0.8.0)
+  undercover (~> 0.9.0)
   unicode-emoji (~> 4.0)
   uri (~> 1.1.1)
   valid_email (~> 0.1)
@@ -2868,18 +2866,18 @@ CHECKSUMS
   RedCloth (4.3.4) sha256=5231b2fdd91a933915cba330e5fd1a74025e77b56f57b7404c7191ebf2812297
   acme-client (2.0.35) sha256=b34fc70e119a128cf1d8b38218d4aa5e86fa3c09e76df18470359fd216ac9172
   action_dispatch-draw_all (0.1.0)
-  actioncable (7.2.3.1) sha256=d3bf40a3f4fc79a09709878f0e5c43a5e2d8e6607089f6b38f9472b8715eb33c
-  actionmailbox (7.2.3.1) sha256=a4e73480c97ab2fff5a416f92c54b065b1a6564ea4a807d42e0b83a94d4ec541
-  actionmailer (7.2.3.1) sha256=f578b6d5c5f81a20b6f6a796187698890c8348c041daa5e2e7cf7814ac520467
-  actionpack (7.2.3.1) sha256=b66afe7f937273270cb63f03bde7af7ba850017867766e8848d06d3e12e1e4ca
-  actiontext (7.2.3.1) sha256=5b1418f407ea347b98084a62b9b6caa1d3b1eb482d18dbbb69fad43f242843e3
-  actionview (7.2.3.1) sha256=de19b86843391762ac24a6287c30fbba11cd475fa4d4b664924d5fb7a2f1ff7c
-  activejob (7.2.3.1) sha256=0bc4227ce371b82da119cd27ed91e0deb9b744bbfa266b86e4bd8d1e2a8f6ed8
-  activemodel (7.2.3.1) sha256=39e1869b85e7a0b64a8ccddf19f3fb0c44261b329785384bb88f878eab51c0d0
-  activerecord (7.2.3.1) sha256=b89513e275da5b34183c5f2a497c154b02dcc7c811d399ab557e67e36170a05d
+  actioncable (8.0.5.2) sha256=6841f8f3e2e605b8ac95369cbcd5a323ebc4b399e65b60fba309ec6e16b22b76
+  actionmailbox (8.0.5.2) sha256=45fa1d741696c0939d3724b660286f247fd1b676e084b22e68cb22c38486b78c
+  actionmailer (8.0.5.2) sha256=b3a86551c40a67ce00349573d83a60588a92a404d850bc3541b58cdfe831da9e
+  actionpack (8.0.5.2) sha256=5b96a0a841192954151047b4f6e8d992d56f767922e53b9e2c94449a26aebd61
+  actiontext (8.0.5.2) sha256=de4f3d9faea828f56be86dd48ade24d5f87b0318f0282fcdab338b754d4ad7f1
+  actionview (8.0.5.2) sha256=8bba8b4a165a555eda0d9bf1c035de0644a77b6700fc5f214a7c0f75ae241cab
+  activejob (8.0.5.2) sha256=7360cc455bd78d5f215ffaa062b229ac68bf8ba41c963d96a919ebc5f0e3618e
+  activemodel (8.0.5.2) sha256=8aabf86d1dc1516f47329d0cc8d61dea2af9652606e1bbfa467558bef615f375
+  activerecord (8.0.5.2) sha256=f2abc9288493a2ca9617a2287c229daad425d2eeb74f44027a8cdb3b46055d14
   activerecord-gitlab (0.2.0)
-  activestorage (7.2.3.1) sha256=0b224ea42e6256d3e33768bdccad8e3c9110a5140fc9faf98bde8873dd5dffab
-  activesupport (7.2.3.1) sha256=11ebed516a43a0bb47346227a35ebae4d9427465a7c9eb197a03d5c8d283cb34
+  activestorage (8.0.5.2) sha256=556c548b9b0ae5ddc3ec4e5278c065cb48d0fa5ca93c1f2a020e484b8e4c1d44
+  activesupport (8.0.5.2) sha256=673acec3133cc8108a03d5ae0e3a9d0f5c7f818d02db33bcfed527a6c57bcdd1
   addressable (2.9.0) sha256=7fdf6ac3660f7f4e867a0838be3f6cf722ace541dd97767fa42bc6cfa980c7af
   aes_key_wrap (1.1.0) sha256=b935f4756b37375895db45669e79dfcdc0f7901e12d4e08974d5540c8e0776a5
   akismet (3.0.0) sha256=74991b8e3d3257eeea996b47069abb8da2006c84a144255123e8dffd1c86b230
@@ -2916,6 +2914,7 @@ CHECKSUMS
   aws-sigv4 (1.9.1) sha256=7753e320c39f80f82f9e0883b30de0e7b99e756adbaedc80c50b6ad59d49c379
   axe-core-api (4.12.0) sha256=9d0284681faacfc0d8609f13da389483814e9ab545b01e99909a6d8fdc312d72
   axe-core-rspec (4.12.0) sha256=0ddd7af16b2959bfa24562bc8ebdcbbe4d7aa2e3b495591f3cd9969033f01021
+  az-identity (0.1.0) sha256=bee96353546e3f571488c7f238b4d72a96f572f0732343363414d9ccac40b3f9
   babosa (2.0.0) sha256=a6218db8a4dc8fd99260dde8bc3d5fa1a0c52178196e236ebb31e41fbdcdb8a6
   backport (1.2.0) sha256=912c7dfdd9ee4625d013ddfccb6205c3f92da69a8990f65c440e40f5b2fc7f75
   base32 (0.3.4) sha256=cb9810ab7c79862ed6ead254b3a44fa2535d088396cd412eef38bdc206055aba
@@ -2932,10 +2931,10 @@ CHECKSUMS
   bigdecimal (3.3.1) sha256=eaa01e228be54c4f9f53bf3cc34fe3d5e845c31963e7fcc5bedb05a4e7d52218
   bindata (2.5.1) sha256=53186a1ec2da943d4cb413583d680644eb810aacbf8902497aac8f191fad9e58
   binding_of_caller (1.0.0) sha256=3aad25d1d538fc6e7972978f9bf512ccd992784009947c81633bea776713161d
-  bootsnap (1.26.0) sha256=ca96237015e6cd74a02963d5821cf00ac5ea134653b323e8cd6d702a7718bf1b
+  bootsnap (1.26.1) sha256=5b5bd90f8f13ea338627c1d56ffbe2ea25e743ac48c2afec1a9bea3a06a264e2
   browser (5.3.1) sha256=62745301701ff2c6c5d32d077bb12532b20be261929dcb52c6781ed0d5658b3c
   builder (3.3.0) sha256=497918d2f9dca528fdca4b88d84e4ef4387256d984b8154e9d5d3fe5a9c8835f
-  bullet (8.0.8) sha256=b4b9905eb6b803d9a0ba620944ed79c8bb27ff3ca90ef8f8e39ff21db5b7c542
+  bullet (8.3.1) sha256=e38418cc49c9cf3fae2a2a0f04ec152fec4b57f12752b6e678f54bf847baab53
   byebug (12.0.0) sha256=d4a150d291cca40b66ec9ca31f754e93fed8aa266a17335f71bb0afa7fca1a1e
   capybara (3.40.0) sha256=42dba720578ea1ca65fd7a41d163dd368502c191804558f6e0f71b391054aeef
   capybara-screenshot (1.0.27) sha256=afa1896cc23df77be1774e8d3b3ce3953bf060aeaa04ff87607b5daf689174f2
@@ -2964,7 +2963,7 @@ CHECKSUMS
   countries (4.0.1) sha256=d32e8a3c0b22949f1a41ea6d9005f5168ffce226f8fe077d1d6be785fffa81c5
   coverband (6.2.2) sha256=0e525f3ad256d2610fee489e937fb978388a9ad2d1157c230303a58fc839a6e3
   crack (1.0.1) sha256=ff4a10390cd31d66440b7524eb1841874db86201d5b70032028553130b6d4c7e
-  crass (1.0.6) sha256=dc516022a56e7b3b156099abc81b6d2b08ea1ed12676ac7a5657617f012bd45d
+  crass (1.0.8) sha256=7a0145c7a2c59f8e7923b3a69ce819c444823a00a5127d805298fea13be24efe
   creole (0.5.0) sha256=951701e2d80760f156b1cb2a93471ca97c076289becc067a33b745133ed32c03
   cronex (0.15.0) sha256=21c794e085fad2951c4f2e279f440340a35ba2297e0b738f22f263f69fbe2186
   css_parser (1.22.0) sha256=f274988a40c6178305530d60e7deb5162f7b5538b701b61b5488fc703e5b40c1
@@ -2981,7 +2980,7 @@ CHECKSUMS
   debug (1.11.1) sha256=2e0b0ac6119f2207a6f8ac7d4a73ca8eb4e440f64da0a3136c30343146e952b6
   debug_inspector (1.1.0) sha256=eaa5a2d0195e1d65fb4164e8e7e466cca2e7eb53bc5e608cf12b8bf02c3a8606
   declarative (0.0.20) sha256=8021dd6cb17ab2b61233c56903d3f5a259c5cf43c80ff332d447d395b17d9ff9
-  declarative_policy (2.2.0) sha256=add19e3704f28efb590f4983d212413cc3b8d4056ca475613f0ef234d890cd05
+  declarative_policy (2.3.0) sha256=d2a464496bbb4317ee8fac6b10efce5c99c7add74c3102afdcfc4b4d0cdbdd79
   derailed_benchmarks (2.2.1) sha256=654280664fded41c9cd8fc27fc0fcfaf096023afab90eb4ac1185ba70c5d4439
   devfile (0.5.5) sha256=b719be258d19919a696295178121d55b9724a7873f0f1162ace8f3b21a7bc993
   devfile (0.5.5-aarch64-linux) sha256=c6c5800c852ad2f496aa313d921269995c5f2678dd452e0fceacfcc9315be6b2
@@ -2996,7 +2995,7 @@ CHECKSUMS
   diffy (3.4.4) sha256=79384ab5ca82d0e115b2771f0961e27c164c456074bd2ec46b637ebf7b6e47e3
   digest-crc (0.6.5) sha256=5ca456f3352dc5ff17eb95deb3dd5a79dc79f8bf751d8005abca5b7b9b252124
   domain_name (0.5.20190701) sha256=000a600454cb4a344769b2f10b531765ea7bd3a304fe47ed12e5ca1eab969851
-  doorkeeper (5.9.3) sha256=e6d120235bd134494bd02d08e8063c994fc1a58a681285077e671529bfc5d90b
+  doorkeeper (5.9.9) sha256=691fc87815c2ea7c075518be26855c2343bb3cf6a41400a92a5782f62786ec86
   doorkeeper-device_authorization_grant (1.0.3) sha256=94c3ac12a0d50942850ecd58ed64298b397a5e903e8880cb68d4085600932679
   doorkeeper-openid_connect (1.10.5) sha256=1382e5573e2fdfef2b16ce9969af777e61496b8e9cff0197789d8bf9c12efb02
   dotenv (2.7.6) sha256=2451ed5e8e43776d7a787e51d6f8903b98e446146c7ad143d5678cc2c409d547
@@ -3022,14 +3021,12 @@ CHECKSUMS
   erb (6.0.4) sha256=38e3803694be357fe2bfe312487c74beaf9fb4e5beb3e22498952fe1645b95d9
   error_tracking_open_api (1.0.0)
   erubi (1.13.1) sha256=a082103b0885dbc5ecf1172fede897f9ebdb745a4b97a5e8dc63953db1ee4ad9
-  escape_utils (1.3.0) sha256=dffb7010922880ace6ceed642156c64e2a64620f27e0849f43bc4f68fd3c2c09
   et-orbi (1.2.11) sha256=d26e868cc21db88280a9ec1a50aa3da5d267eb9b2037ba7b831d6c2731f5df64
   ethon (0.16.0) sha256=bba0da1cea8ac3e1f5cdd7cb1cb5fc78d7ac562c33736f18f0c3eb2b63053d9e
-  excon (1.3.0) sha256=d83d3bc2a46a74f969406071e0acc32971381a01d7382a79fa75529fb28046be
+  excon (1.8.0) sha256=56d414519bff28bf95dd800ad4690a2fc0b8a49caf00367b70ecdbac71f91c93
   execjs (2.8.1) sha256=6d939919cfd81bcc4d6556f322c3995a70cfe4289ea0bd3b1f999b489c323088
   expgen (0.1.1) sha256=4e6a0f65b210a201d6045debb3e62a24e33251a49f81a11b067d303a60d3a239
   expression_parser (0.9.0) sha256=2b56db3cffc48c3337f4f29f5bc2374c86e7ba29acb40269c74bb55af9f868a4
-  extended-markdown-filter (0.7.0) sha256=c8eeef7409fbae18c6b407cd3e4eeb5d25c35cb08fe1ac06f375df3db2d4f138
   factory_bot (6.5.0) sha256=6374b3a3593b8077ee9856d553d2e84d75b47b912cc24eafea4062f9363d2261
   factory_bot_rails (6.5.1) sha256=d3cc4851eae4dea8a665ec4a4516895045e710554d2b5ac9e68b94d351bc6d68
   faraday (2.14.4) sha256=9bb4408c44621b0dbaaaa39e5dbfc4dbe58cc6751b6eb94d16ae9e1f2f2fab6e
@@ -3072,13 +3069,12 @@ CHECKSUMS
   fugit (1.11.2) sha256=4c2e234f750c78d4514d0ca343a0b923847eac3846976fdb23ed4245d8fde6fe
   fuzzyurl (0.9.0) sha256=542efa80f2bcaadbdc402c2f0b572f2e335a1d53e375aecad68bbb3d86860c0f
   gapic-common (1.1.0) sha256=3270ab3c5135012a4ab4d8848f945cf35014192f24504cdb40c66fc67f1beaa3
-  gdk-toogle (1.0.2) sha256=f078ea960c5a9c1e18a3ceda39e12fca73122e14fe1726873b8d03d9d11fd447
-  gemoji (3.0.1) sha256=80553f2f4932a7a95fb1b3c7c63f7dd937e7c8c610164bbdea28fd06eba5f36d
+  gdk-toogle (1.2.1) sha256=21493e527d8d2cc67a09ac49b2f15e96266500329e4166ee4dcb6a4952ff4966
   get_process_mem (0.2.7) sha256=4afd3c3641dd6a817c09806c7d6d509d8a9984512ac38dea8b917426bbf77eba
   gettext (3.5.2) sha256=ada02c59aa7e9f56bd2522faedaed16421dd2f3ddb5fe28628c0be5abcbf3c74
   gettext_i18n_rails (1.13.0) sha256=d4a4739d928b6ce52a2d694d33a831dcb06c7c8e197b3172fc73dfaa20ac8ee6
   git (1.19.1) sha256=b0a422d9f6517353c48a330d6114de4db9e0c82dbe7202964a1d9f1fbc827d70
-  gitaly (19.4.2) sha256=a3b1324ccc05aaacab2d078278384ca8434a78d6559dc8906b580efa7e61aeaa
+  gitaly (19.5.2) sha256=d190959101d0b1df0477b44cad7004fff1c272cba0acd1f10d3e7b9d3d16cf10
   gitlab (6.1.0) sha256=4ae1f866a1f5ae07aa1125e86c0a656b2ad0fe1d78d5ad91b8bc3b67d66063a5
   gitlab-active-context (0.0.1)
   gitlab-backup-cli (0.0.1)
@@ -3091,35 +3087,39 @@ CHECKSUMS
   gitlab-cloud-connector (1.54.0) sha256=46c93e3ce7d26ba8df37d31ea068770e0c8b23cf0fd9375b48d27d301ec7571e
   gitlab-configs (0.1.0)
   gitlab-crystalball (1.1.3) sha256=ea9a90d659704a042d763ce6d343a9f664cd650e0787a19adec7036ea4390861
-  gitlab-dangerfiles (4.12.0) sha256=0b8b7b00bf1ab155c3ab37cfc7c9815b5b82f403f85ddaf62aea137129403072
+  gitlab-dangerfiles (4.14.0) sha256=941503ef991829ef3edd2ff26a82e689bc4f2af3aa498a7e4912d835329ee3bf
   gitlab-database-data_isolation (0.1.0)
+  gitlab-declarative_enum (0.1.0)
   gitlab-deploy-driver-argo-rollouts (0.7.0)
-  gitlab-duo-workflow-service-client (0.13)
-  gitlab-email_handler (0.1.0)
+  gitlab-diff (0.1.0)
+  gitlab-duo-workflow-service-client (0.16)
+  gitlab-email_handler (0.1.0) sha256=832527c08d57b335396ff01fc82d7c2d63d3d26188e35f0740ed79dd904ef520
   gitlab-experiment (2.0.0) sha256=05183dee7ddad1ef183de43c2c330e57a1457f679744c19c61f637e1135d3c76
   gitlab-fog-azure-rm (2.5.2) sha256=075f28509c83e717f39eaaea44c4c877ded5808e7b06150b37b99876ae50fbed
-  gitlab-glaz (2.1.0) sha256=d6e9c22977cdcfc2216c58d883134367998110b6641c6ba42f0af6e4004aea58
-  gitlab-glaz (2.1.0-aarch64-linux-gnu) sha256=351a1fef8411701add9f18855ec29c846aafd67d136af29bb9bac5c06d66dfcf
-  gitlab-glaz (2.1.0-arm64-darwin) sha256=52e03d8c9290bd7883deb6f0ab139fc949f1f5b5ee46170c79372c5713ce3083
-  gitlab-glaz (2.1.0-x86_64-darwin) sha256=2e5f5531f98b0a81797013448fd2a9f5540ccb6bcc9565651332d8e9eff61844
-  gitlab-glaz (2.1.0-x86_64-linux-gnu) sha256=3fb2cc14cb6866e2e6abd5f933af7af961cbfb44866ffa9bb8f2668be55a3e87
-  gitlab-glfm-markdown (0.0.45) sha256=50853c490a934d6e608f89901448b326aef8e4a97b96bedde4cacc7c91e7ae46
-  gitlab-glfm-markdown (0.0.45-aarch64-linux-gnu) sha256=df74b5839389812583b31b355f2b77b45effd3fab9b61d01e23e974cf8af7d67
-  gitlab-glfm-markdown (0.0.45-arm64-darwin) sha256=2e972c5c20b51af15b458afa846b02024bcec6b1746cb07be333b97a629e1aa2
-  gitlab-glfm-markdown (0.0.45-x86_64-darwin) sha256=301d2d422449f82e35e0a0629e62a7494d72e59c088bc835665a049c0c65d09a
-  gitlab-glfm-markdown (0.0.45-x86_64-linux-gnu) sha256=20b0420a0340610956ed13da7c11abe451a8d575c1164e09987becfbf5c3c14e
+  gitlab-glaz (2.2.0) sha256=9d1cb94324c3d3604b2bd732c878a725c2aca32ac7f64023e44a1a58aebd9510
+  gitlab-glaz (2.2.0-aarch64-linux-gnu) sha256=480b3ef74a404b3f710f9d5f5c323faee2b446e5162f9e38e428f20f697a713f
+  gitlab-glaz (2.2.0-arm64-darwin) sha256=e73f946d72c8880c2cafb7ad43c7972b239279fb760975774cb84eec50b55007
+  gitlab-glaz (2.2.0-x86_64-darwin) sha256=768750f13e6105bc7ee5661f7d1545f665bd9de5a682dc5926af999213be638d
+  gitlab-glaz (2.2.0-x86_64-linux-gnu) sha256=807f857b55d4f831c97a8bd0795a21d6d78086eaeb33fbf8a61f1e67fb196888
+  gitlab-glfm-markdown (0.0.48) sha256=6341dd3dc839e3ed82345c51608c3f7f5a6955e9dc472bd123034bedcd5275b2
+  gitlab-glfm-markdown (0.0.48-aarch64-linux-gnu) sha256=5ddaa28fefa0857302c2575beda965bff38c51132140fdbe5b04a03270014368
+  gitlab-glfm-markdown (0.0.48-arm64-darwin) sha256=cbe266206251cd702b8b96ac1049aa9920e08f34bda1ebf9b21cb5c6338afa3d
+  gitlab-glfm-markdown (0.0.48-x86_64-darwin) sha256=efc5e88dfc328754cad911a11a2d97116f3d2917401daf53afe25192dd241271
+  gitlab-glfm-markdown (0.0.48-x86_64-linux-gnu) sha256=4c4f6c72308ada1ae9c980cdc479756036a83708ff04e05f931df883facc3c87
   gitlab-grape-openapi (0.8.0) sha256=ee5e324cea2f5ad4a83a9b60ad54c40943e0687059083f91b8bc70e81968eb00
   gitlab-housekeeper (0.1.0)
   gitlab-http (0.1.0)
   gitlab-iam-grpc (0.1.0)
   gitlab-kas-grpc (19.4.0.pre.rc1) sha256=ebe94f6a8611d43ab1f09967bb997185a1745716caa429a4f359387a79ec8a91
-  gitlab-labkit (5.5.0) sha256=148d96b89574c8dbed3bebdbc713b4b31b80aab9e77c90d701e2750f31ee7f0a
+  gitlab-labkit (5.8.0) sha256=62cf6bd8c30a1738862f45e439ad82e1aa10a4be45caf908f53eec391e862bd0
   gitlab-license (2.6.0) sha256=2c1f8ae73835640ec77bf758c1d0c9730635043c01cf77902f7976e826d7d016
   gitlab-mail_room (1.1.0) sha256=784847b914a6636b30264fd8a042c15e39f3473f3acd78ebd254ac0a885a5878
   gitlab-markup (2.2.0) sha256=a6f494202983262961e8a68f95018a8f971aaa60f396552337e0fb910f6e68d7
   gitlab-mfe (0.1.0)
   gitlab-net-dns (0.15.0) sha256=d229aae205055b86b2ad166981257eb589ce6d6a146aa79b3ea2b1e5d9741f46
-  gitlab-orbit-proto (0.156.0) sha256=8698543385380bc4bafb885d71a8d1bb3f31a966bd6f3d54c6c36006672be1ba
+  gitlab-orbit-proto (1.2.1) sha256=f91235a49bac564f730e832d5f4b122a14979446843b85d82d441a1a72e02a34
+  gitlab-platform-core (0.1.0)
+  gitlab-platform-database (0.1.0)
   gitlab-policy-store (0.1.0)
   gitlab-rspec (0.1.0)
   gitlab-rspec-metrics-exporter (0.2.0) sha256=9d05ee0437d30cc59d78437e795916e13746f070ea2423e88e9325e96bd09c63
@@ -3128,28 +3128,28 @@ CHECKSUMS
   gitlab-safe_string_conversion (0.1.0)
   gitlab-schema-validation (0.1.0)
   gitlab-sdk (0.3.1) sha256=48ba49084f4ab92df7c7ef9f347020d9dfdf6ed9c1e782b67264e98ffe6ea710
-  gitlab-secret_detection (0.46.0) sha256=8e4d729b77b34b1925f39e08680defeb44be38a68df46d205f025893029db141
+  gitlab-secret_detection (0.47.0) sha256=7e6cae7a677a2641f78120efe372a7c16135a79de5c45cefb8a18e5a46dd5361
   gitlab-security_report_schemas (0.2.1.min15.0.0.max15.2.4) sha256=4a9fc031d6c5374ab2bc6a8ae82ca27659b55e5fd712b61993ae527361579d17
   gitlab-sidekiq-fetcher (0.12.1)
   gitlab-styles (14.1.0) sha256=f39bc5619636bad3690d574438d70b865f48e38d57a38d7823bdeff2a90d2d5a
-  gitlab-test-balancing (0.1.0)
+  gitlab-test-balancing (0.2.0) sha256=992d7a2f85d7bdbc4ed2ddb00641f146bb5a8e72ecd0251c5023ea77fd6e6a82
   gitlab-topology-service-client (0.1)
   gitlab-utils (0.2.0)
   gitlab_chronic_duration (0.12.0) sha256=0d766944d415b5c831f176871ee8625783fc0c5bfbef2d79a3a616f207ffc16d
   gitlab_omniauth-ldap (2.3.0) sha256=167036fe37c2711f2e1d2047260766e4c9b31ac37dfc873b101bcd4ea2a3a3b4
-  gitlab_quality-test_tooling (3.22.1) sha256=8eaff0c94046d5de03a647c9baaf4ec8b34925642920d9a3aed467196c682456
-  gitlab_query_language (0.41.0) sha256=294fb98ab1dc9305b9779683c2d911901f85ce3d933c5b23564d317d56bb4d3b
-  gitlab_query_language (0.41.0-aarch64-linux-gnu) sha256=c084b8ada473652505b51706f7e3c38b3415d4b04bcf34edface7a472afcf824
-  gitlab_query_language (0.41.0-arm64-darwin) sha256=ea320b694745e9c4f71d9e81baf043226b0a032147d3302a534a2ef48596dc17
-  gitlab_query_language (0.41.0-x86_64-darwin) sha256=d3d043826165e0fa371493d04831fc450fec37ed154fbb3dde64e24b08b64a6a
-  gitlab_query_language (0.41.0-x86_64-linux-gnu) sha256=968ab88e5a82dde4522779f52df43e97451f4f3aa71c9caeb4f6f096c826842c
+  gitlab_quality-test_tooling (3.23.1) sha256=d37e0be2f1948fe8054ccd64ff1894b186396a0ee750ff0a771b7f3cd75de91b
+  gitlab_query_language (0.42.0) sha256=bf4eebe978b638b776722c30d3fd768674e0e20043fb22ed26426c737b130ce0
+  gitlab_query_language (0.42.0-aarch64-linux-gnu) sha256=e91a8ef3a3cb7eb1ea246608a9312c5d4851e80ff4631be015747553edca0fb2
+  gitlab_query_language (0.42.0-arm64-darwin) sha256=8cac4287c65996fc5490877e97b91e0e781ba603b2a4bf1c71be4b998d80a94e
+  gitlab_query_language (0.42.0-x86_64-darwin) sha256=deda73665dbef89d339d171284514749a13e82950e9eea65f0768cc6b5ba4113
+  gitlab_query_language (0.42.0-x86_64-linux-gnu) sha256=007dbf1f9797d963ec92c1e7a342bf87b897e79892261009c8ae687966e38f0b
   globalid (1.1.0) sha256=b337e1746f0c8cb0a6c918234b03a1ddeb4966206ce288fbb57779f59b2d154f
   gon (6.6.0) sha256=4c0be4e4f05fc8eb5db5ac2f7d47ae28ee04826f2b153338f7fb03c0e8f6ecd1
   google-apis-androidpublisher_v3 (0.107.0) sha256=b8207eecc89e6a9f7ea11aa88a07bccdcae5ca90121330079db4ef4696a2f3ff
   google-apis-cloudbilling_v1 (0.41.0) sha256=5d82d6e8ef39023ea6e23cac66cb72a3d824517ac65be459817efb38853bfcfc
   google-apis-cloudresourcemanager_v1 (0.45.0) sha256=ea936d4d51dd0556fb93f4a78131c0441c308906bf076d543c8852dbeec27d45
   google-apis-compute_v1 (0.154.0) sha256=8209a6414ccdf0f59a13ae4d0c4cc3c021689d2839b3be086fdf2ebc357d2452
-  google-apis-container_v1 (0.100.0) sha256=5a5ae56036e384830263de6d48ed9b9f9ef26818b28b6b027206432e718d1853
+  google-apis-container_v1 (0.119.0) sha256=1778ab50d6b3b80cf46150db445f2ebf7e9b4b554df7eb43a44cf5fc9b9a4c08
   google-apis-container_v1beta1 (0.107.0) sha256=6f3c10d86b54106525cf91850fd7597b8b70852360edaab39f7a1af96c59691a
   google-apis-core (0.18.0) sha256=96b057816feeeab448139ed5b5c78eab7fc2a9d8958f0fbc8217dedffad054ee
   google-apis-dns_v1 (0.36.0) sha256=5dd273d78ab37d03d1bc07837186f79ad0399e9f2b8b1ec2629ed682ea347d47
@@ -3167,7 +3167,7 @@ CHECKSUMS
   google-cloud-env (2.2.1) sha256=3c6062aee0b5c863b83f3ce125ea7831507aadf1af7c0d384b74a116c4f649cf
   google-cloud-errors (1.3.0) sha256=450b681e24c089a20721a01acc4408bb4a7b0df28c175aaab488da917480d64b
   google-cloud-location (0.6.0) sha256=386c99ca156e5cac413731c055d7d9c55629860129ad7658a2bf39ea5004d2d0
-  google-cloud-storage (1.62.0) sha256=e2c3c08bf8fd40d50be92304084942203314d4fc0ee52028e99f9359c3ad1330
+  google-cloud-storage (1.62.1) sha256=10dbf2ebda3af1b4b841335364cb889827c6cb17bf6c9f8bc5313b6bef7a4d3c
   google-cloud-storage_transfer (1.2.0) sha256=132901f50889e02a0d378e6117c6408cbfc4fdbd15c9d31fabec4f4189ef1658
   google-cloud-storage_transfer-v1 (0.8.0) sha256=9dbef80275db556e046bb24139ca6559affe641d1e38b2537b8caaf2f8896176
   google-logging-utils (0.1.0) sha256=70950b1e49314273cf2e167adb47b62af7917a4691b580da7e9be67b9205fcd5
@@ -3184,12 +3184,9 @@ CHECKSUMS
   grape (3.2.1) sha256=448072f55904e5a4dca2e3781f0a373942514be65402cafb6177f5bc73db1b94
   grape-entity (1.1.0) sha256=ab6a1004e57791834e8497d5e85a3c101b72144d8ca31462a26e6d0a380c3d89
   grape-path-helpers (2.1.0) sha256=908155cdc6e33fbca28bd44b4e1467d904fe36b45ef61bee62b7bfa28f5c7726
-  grape-swagger (2.1.4) sha256=3279351bebafbca24e0331b9f7c6dbfefb262042a1f3d224ed41cf2be4aee35b
-  grape-swagger-entity (0.7.1) sha256=082144811cdd14c15b9d9f0a27a4e3ff9c27c7081130d334a3de59953769b37d
-  grape_logging (3.0.0) sha256=7b62d984ce96df15d120508668debe307e6a59ac1c511f1d9b5f3b4bea793e13
+  grape_logging (3.0.1) sha256=371fb9ae4689c98bc6def715f9e4c3ef3681290a23de296822cd38ece262e98a
   graphlyte (1.0.0) sha256=b5af4ab67dde6e961f00ea1c18f159f73b52ed11395bb4ece297fe628fa1804d
   graphql (2.6.10) sha256=9b7c8633767f516ff9d48a8d6305b2a00a2101c82aa871b92e69086944f9f83e
-  graphql-docs (5.2.0) sha256=44d41724529f531adf9265ded7478b74b0c4b927cddc8b9f114337a73f32de08
   grpc (1.81.1) sha256=9e5772153fe13a389654e9d397a90400f0077307fb4369f79f941d96c72e89cb
   grpc (1.81.1-aarch64-linux-gnu) sha256=aa24d7253a2b15d2c3570265a2f58bb8aca0ecd2e1116b7a259d633ebf582445
   grpc (1.81.1-arm64-darwin) sha256=6def610da088597e1a94bafbb36a92f19c456cb7df7bbe9618aeb63e8805ae9a
@@ -3203,7 +3200,7 @@ CHECKSUMS
   guard (2.16.2) sha256=71ba7abaddecc8be91ab77bbaf78f767246603652ebbc7b976fda497ebdc8fbb
   guard-compat (1.2.1) sha256=3ad21ab0070107f92edfd82610b5cdc2fb8e368851e72362ada9703443d646fe
   guard-rspec (4.7.3) sha256=a47ba03cbd1e3c71e6ae8645cea97e203098a248aede507461a43e906e2f75ca
-  gvltools (0.4.0) sha256=dc602bff42931a2b985bd4f27bafeae728fa61bed014aaafdb9e7c246616965e
+  gvltools (0.5.0) sha256=a15e480b3860e7e9661e5e53aff9b1802fe9018fa42a5e845adc2a19a7bcc65d
   haml (5.2.2) sha256=6e759246556145642ef832d670fc06f9bd8539159a0e600847a00291dd7aae0c
   haml_lint (0.75.0) sha256=d1e8c36deb96e3b23aae16da35b5b72c44236a66c1261b89edfae1b8306064c7
   hamlit (3.0.3) sha256=5beafd7834a0f99fd3c041a7dfd3cfa3688159bddc905083c1866f2519f5ceea
@@ -3226,9 +3223,8 @@ CHECKSUMS
   httpclient (2.9.0) sha256=4b645958e494b2f86c2f8a2f304c959baa273a310e77a2931ddb986d83e498c8
   i18n (1.14.8) sha256=285778639134865c5e0f6269e0b818256017e8cde89993fdfcbfb64d088824a5
   i18n_data (0.13.1) sha256=e5aa99b09a69b463bb0443fc1f9540351a49f3d1541c5e91316bafa035c63f66
-  icalendar (2.12.4) sha256=acf9b8b166dad4679b8be2cc3202260896c199ab7302f748c760c97e9d32e3a2
+  icalendar (2.12.5) sha256=bda963d46bb08d9de1366eff05308c1e60a178532422fcc11d60360f84f58156
   ice_cube (0.16.4) sha256=da117e5de24bdc33931be629f9b55048641924442c7e9b72fedc05e5592531b7
-  imagen (0.2.0) sha256=369fe912078877dba92615ebfc6f35a7d833e31f24f47bdd3ad5371a4139e24b
   invisible_captcha (2.3.0) sha256=309ee5a5e891ecfb732c85b12f1aa9252a648df6f2761b3b41205e824e30ff15
   io-console (0.8.2) sha256=d6e3ae7a7cc7574f4b8893b4fca2162e57a825b223a177b7afa236c5ef9814cc
   io-event (1.21.1) sha256=b3088f89ad67edf9be9fc2f48a5fae0790e92862487551eeb337b49098eb99e6
@@ -3246,12 +3242,13 @@ CHECKSUMS
   json_schemer (2.4.0) sha256=56cb6117bb5748d925b33ad3f415b513d41d25d0bbf57fe63c0a78ff05597c24
   jsonb_accessor (1.4.2) sha256=e0197ce6f13b2ef489a67aa1c63c634e8efe49553191b5e61e9e2628dd554013
   jsonpath (1.1.2) sha256=6804124c244d04418218acb85b15c7caa79c592d7d6970195300428458946d3a
+  junit_merge (0.1.2) sha256=51c67779c5d76c625b8bd13b6b8a1bcc1ae0f77e8ea964af5b2adc3c245929f2
   jwt (2.10.3) sha256=e4d9352fbc7309b1a7448c7dd713dfe4d8c47077af80759cdbed8f878ea0b484
   kaminari (1.2.2) sha256=c4076ff9adccc6109408333f87b5c4abbda5e39dc464bd4c66d06d9f73442a3e
   kaminari-actionview (1.2.2) sha256=1330f6fc8b59a4a4ef6a549ff8a224797289ebf7a3a503e8c1652535287cc909
   kaminari-activerecord (1.2.2) sha256=0dd3a67bab356a356f36b3b7236bcb81cef313095365befe8e98057dd2472430
   kaminari-core (1.2.2) sha256=3bd26fec7370645af40ca73b9426a448d09b8a8ba7afa9ba3c3e0d39cdbb83ff
-  keela (0.5.0) sha256=56553a9ea0fb3deddbea37ba5cd24a95ea7273ddb51ffa65cb924ff6796511a6
+  keela (0.6.0) sha256=657d18be4fe14c5816a580ff296e5ee51790d17d1b7c291de7f16b29ec464965
   knapsack (4.0.0) sha256=a9422688751989d09a40b4bf7f959a71a3bfe7bc49d3cd610c2fcfb6e45482b8
   kramdown (2.5.2) sha256=1ba542204c66b6f9111ff00dcc26075b95b220b07f2905d8261740c82f7f02fa
   kramdown-parser-gfm (1.1.0) sha256=fb39745516427d2988543bf01fc4cf0ab1149476382393e0e9c48592f6581729
@@ -3271,7 +3268,7 @@ CHECKSUMS
   lockbox (1.4.1) sha256=92a5aad33bd3da8ee0ce5b2ddde4c343e98f644e3b0dbc06157661acbc597260
   logger (1.7.0) sha256=196edec7cc44b66cfb40f9755ce11b392f21f7967696af15d274dde7edff0203
   lograge (0.11.2) sha256=4cbd1554b86f545d795eff15a0c24fd25057d2ac4e1caa5fc186168b3da932ef
-  loofah (2.25.2) sha256=2007f746959ac65552456e04b433e83deb22759ab38c838b4445c70e43425918
+  loofah (2.25.3) sha256=545f14eef0cc2a7de80df560530d593232b7c07e515c5c4e37532d9cb5b0185c
   lookbook (2.3.15) sha256=e635123d16a4da30f10952fe93b399b5049bf3338670a9768dfc0f66da915f73
   lru_redux (1.1.0) sha256=ee71d0ccab164c51de146c27b480a68b3631d5b4297b8ffe8eda1c72de87affb
   lumberjack (1.2.7) sha256=a5c6aae6b4234f1420dbcd80b23e3bca0817bd239440dde097ebe3fa63c63b1f
@@ -3288,7 +3285,7 @@ CHECKSUMS
   mini_magick (4.13.2) sha256=71d6258e0e8a3d04a9a0a09784d5d857b403a198a51dd4f882510435eb95ddd9
   mini_mime (1.1.5) sha256=8681b7e2e4215f2a159f9400b5816d85e9d8c6c6b491e96a12797e798f8bccef
   mini_portile2 (2.8.9) sha256=0cd7c7f824e010c072e33f68bc02d85a00aeb6fce05bb4819c03dfd3c140c289
-  minitest (5.11.3) sha256=78e18aa2c49c58e9bc53c54a0b900e87ad0a96394e92fbbfa58d3ff860a68f45
+  minitest (5.27.0) sha256=2d3b17f8a36fe7801c1adcffdbc38233b938eb0b4966e97a6739055a45fa77d5
   mixlib-cli (2.1.8) sha256=e6f27be34d580f6ed71731ca46b967e57793a627131c1f6e1ed2dad39ea3bdf9
   mixlib-config (3.0.27) sha256=d7748b1898e4f16502afec1de00b5ad65c6de405114b1b0c65ec61b1a9100148
   mixlib-log (3.2.3) sha256=2a1d3fa83522a320edd493827c901b773fb5d185fac7efd81d028d8e1166a768
@@ -3298,7 +3295,7 @@ CHECKSUMS
   multi_json (1.17.0) sha256=76581f6c96aebf2e85f8a8b9854829e0988f335e8671cd1a56a1036eb75e4a1b
   multi_xml (0.6.0) sha256=d24393cf958adb226db884b976b007914a89c53ad88718e25679d7008823ad52
   multipart-post (2.2.3) sha256=462979de2971b8df33c2ee797fd497731617241f9dcd93960cc3caccb2dd13d8
-  mustermann (3.0.4) sha256=85fadcb6b3c6493a8b511b42426f904b7f27b282835502233dd154daab13aa22
+  mustermann (4.0.1) sha256=91cea92fbd21d80be193a63c5653ac45e9456c0d976039d526a277d98d29cb07
   mustermann-grape (1.1.0) sha256=8d258a986004c8f01ce4c023c0b037c168a9ed889cf5778068ad54398fa458c5
   mutex_m (0.3.0) sha256=cfcb04ac16b69c4813777022fdceda24e9f798e48092a2b817eb4c0a782b0751
   nap (1.1.0) sha256=949691660f9d041d75be611bb2a8d2fd559c467537deac241f4097d9b5eea576
@@ -3318,11 +3315,11 @@ CHECKSUMS
   netrc (0.11.0) sha256=de1ce33da8c99ab1d97871726cba75151113f117146becbe45aa85cb3dabee3f
   nio4r (2.7.5) sha256=6c90168e48fb5f8e768419c93abb94ba2b892a1d0602cb06eef16d8b7df1dca1
   nkf (0.2.0) sha256=fbc151bda025451f627fafdfcb3f4f13d0b22ae11f58c6d3a2939c76c5f5f126
-  nokogiri (1.19.4) sha256=50c951611c92bca05c51411aef45f1cbc50f2821c4802758c5c6d34696533ab5
-  nokogiri (1.19.4-aarch64-linux-gnu) sha256=1269fb644a6de405057a53dd5c762b1209b43ca7424f839454d3dbc677c31a8f
-  nokogiri (1.19.4-arm64-darwin) sha256=a46db9853286e6597b36ebc6953817d15acf3a299583eb3f89fdc6f91dd63527
-  nokogiri (1.19.4-x86_64-darwin) sha256=7fd17057d3e1f00e9954a74b3cd76595d3d4a5ef233b7ed9599047c204f70551
-  nokogiri (1.19.4-x86_64-linux-gnu) sha256=379fae440b28915e3f19d752ce2dcf8465ed2b2fbefd2a7ca0dd497bc981a06a
+  nokogiri (1.19.7) sha256=abe94507c54cb18f872777b16bdca4aad32b1abdc4c52fe843f1c80fbdf992b8
+  nokogiri (1.19.7-aarch64-linux-gnu) sha256=8f5e15d299602456406e1f03a9f3456cceb33a0722811e818d2ee2214eb4c84a
+  nokogiri (1.19.7-arm64-darwin) sha256=f27d7f25f4873fbc3aa35a2cc2fb680c98555fec1925348da439d0869d541142
+  nokogiri (1.19.7-x86_64-darwin) sha256=508e81e8c5f84aaa240dce981bf1c43faae60808726f0ce7024ee92effc5cafe
+  nokogiri (1.19.7-x86_64-linux-gnu) sha256=25865ccb462f714e712fdf8906fde07849cb6704a808e3d629d75baa5af5dd3b
   notiffany (0.1.3) sha256=d37669605b7f8dcb04e004e6373e2a780b98c776f8eb503ac9578557d7808738
   numerizer (0.2.0) sha256=e58076d5ee5370417b7e52d9cb25836d62acd1b8d9a194c308707986c1705d7b
   oauth (1.1.7) sha256=a8cd8a96b8b90d738714da628b5f4a36565e278d1d28d82def3b3664bd71f069
@@ -3418,7 +3415,7 @@ CHECKSUMS
   pact (1.64.0) sha256=0bdd848888580db7f29a7d8789b861b8067370c0ac0eb36ffc4bb7ff3f5f6ea8
   pact-mock_service (3.11.2) sha256=42d9e54546a10229d7915da5383daeb322764c2876a84b4ea521f53c6f1fba51
   pact-support (1.20.0) sha256=41c343a3124fb379684b9ad9f1a0766c5fa18d3b78d433a52e5552d8b9475871
-  paper_trail (16.0.0) sha256=e9b9f0fb1b8b590c8231cfa931b282ba92f90e066e393930a5e1c61ae4c5019d
+  paper_trail (17.0.0) sha256=1c2842061d3874ca7015908e821e2aa14f9b982af2acb2a7974713bf79021c85
   parallel (1.28.0) sha256=33e6de1484baf2524792d178b0913fc8eb94c628d6cfe45599ad4458c638c970
   parlour (9.1.2) sha256=446ce24243e125f0e8c4f9b5722c3b86063d42d8b106c847a7d73a8cc693c382
   parser (3.3.12.0) sha256=21a6d7f755d5a24dfbdc6e6b772e4e879a52e7631a88bc5a3a134606052c9828
@@ -3458,22 +3455,22 @@ CHECKSUMS
   pyu-ruby-sasl (0.0.3.3) sha256=5683a6bc5738db5a1bf5ceddeaf545405fb241b4184dd4f2587e679a7e9497e5
   raabro (1.4.0) sha256=d4fa9ff5172391edb92b242eed8be802d1934b1464061ae5e70d80962c5da882
   racc (1.8.1) sha256=4a7f6929691dbec8b5209a0b373bc2614882b55fc5d2e447a21aaa691303d62f
-  rack (2.2.23) sha256=a8fe9d7e07064770b8ec123663fded8a59ef7e2b6db5cda7173d45a5718ab69c
+  rack (2.2.25) sha256=a5b3cd8f2df29c36ede21aa797c21e643f06792fae7487926102e06abe6da0b8
   rack-attack (6.8.0) sha256=f2499fdebf85bcc05573a22dff57d24305ac14ec2e4156cd3c28d47cafeeecf2
   rack-cors (2.0.2) sha256=415d4e1599891760c5dc9ef0349c7fecdf94f7c6a03e75b2e7c2b54b82adda1b
-  rack-oauth2 (2.2.1) sha256=c73aa87c508043e2258f02b4fb110cacba9b37d2ccf884e22487d014a120d1a5
+  rack-oauth2 (2.3.0) sha256=43e02cf73f13886a0a06499603caeec58aeba6eae1fefc4977c9678b7652c632
   rack-protection (2.2.2) sha256=fd41414dbabbec274af0bdb1f72a48504449de4d979782c9af38cbb5dfff3299
-  rack-proxy (0.7.7) sha256=446a4b57001022145d5c3ba73b775f66a2260eaf7420c6907483141900395c8a
+  rack-proxy (0.8.3) sha256=1e446a37be6d9c59647e710d2df7d23e3b0b4e1b982dab4f188a0354aa1fff0b
   rack-session (1.0.2) sha256=a02115e5420b4de036839b9811e3f7967d73446a554b42aa45106af335851d76
   rack-test (2.2.0) sha256=005a36692c306ac0b4a9350355ee080fd09ddef1148a5f8b2ac636c720f5c463
   rack-timeout (0.7.0) sha256=757337e9793cca999bb73a61fe2a7d4280aa9eefbaf787ce3b98d860749c87d9
   rackup (1.0.1) sha256=ba86604a28989fe1043bff20d819b360944ca08156406812dca6742b24b3c249
-  rails (7.2.3.1) sha256=96c0a0160081ef3f1e407438880f6194c6ec94cdf40c8f83fc7bb22c279eba94
+  rails (8.0.5.2) sha256=84bf06f0b96ebf625f4d120caa9c660f8fd09b3146acc1542679713b2cdda90a
   rails-controller-testing (1.0.5) sha256=741448db59366073e86fc965ba403f881c636b79a2c39a48d0486f2607182e94
   rails-dom-testing (2.3.0) sha256=8acc7953a7b911ca44588bf08737bc16719f431a1cc3091a292bca7317925c1d
-  rails-html-sanitizer (1.7.0) sha256=28b145cceaf9cc214a9874feaa183c3acba036c9592b19886e0e45efc62b1e89
-  rails-i18n (7.0.10) sha256=efae16e0ac28c0f42e98555c8db1327d69ab02058c8b535e0933cb106dd931ca
-  railties (7.2.3.1) sha256=aea3393ee10243ceedcbeccb45458a0d58b524b6d21bf32eff8b93853baae15a
+  rails-html-sanitizer (1.7.2) sha256=a21ef45b7a6639fc8e2282473c547514cb86ae271616162a946bf89148fa2424
+  rails-i18n (8.1.0) sha256=52d5fd6c0abef28d84223cc05647f6ae0fd552637a1ede92deee9545755b6cf3
+  railties (8.0.5.2) sha256=4b43a2c134a1b9887dd9ef659c71f61e8376d18a8fc52a09471979666b919fa6
   rainbow (3.1.1) sha256=039491aa3a89f42efa1d6dec2fc4e62ede96eb6acd95e52f1ad581182b79bc6a
   rake (13.4.2) sha256=cb825b2bd5f1f8e91ca37bddb4b9aaf345551b4731da62949be002fa89283701
   rake-compiler-dock (1.12.0) sha256=f13205c2738f3d2053afcd03491a9e4541b22a59a0bfc53fc8bc883bd8188023
@@ -3495,6 +3492,7 @@ CHECKSUMS
   redis (5.4.1) sha256=b5e675b57ad22b15c9bcc765d5ac26f60b675408af916d31527af9bd5a81faae
   redis-actionpack (5.5.0) sha256=dc0570b78c14ec62b35c17b97fab778ee5986bc55e695bfb6826488088693311
   redis-client (0.30.1) sha256=5151bc5c7bbfe48623732cdae3b900d8a22dc691cc7cdfacfb351ac55116522d
+  redis-cloud-auth (0.1.1) sha256=1ee536956753fd5b6211659363c5e059f4025cae8891fa8a672e199459b1c3b6
   redis-cluster-client (0.17.1) sha256=78059b7810cd5afa62b3dc44c6aa24f42d23276406d69d660b6010361d96cd4a
   redis-clustering (5.4.1) sha256=87444bb101fda5f1ef73b87243759224ca5952f3fe3c73842a2b8f78e45844ea
   redis-namespace (1.11.0) sha256=e91a1aa2b2d888b6dea1d4ab8d39e1ae6fac3426161feb9d91dd5cca598a2239
@@ -3518,16 +3516,16 @@ CHECKSUMS
   rouge (5.1.0) sha256=b77c632842ab7f5147940212f0345808cccfbce864fd5b631d7d12a35ac85452
   rqrcode (2.2.0) sha256=23eea88bb44c7ee6d6cab9354d08c287f7ebcdc6112e1fe7bcc2d010d1ffefc1
   rqrcode_core (1.2.0) sha256=cf4989dc82d24e2877984738c4ee569308625fed2a810960f1b02d68d0308d1a
-  rspec (3.13.0) sha256=d490914ac1d5a5a64a0e1400c1d54ddd2a501324d703b8cfe83f458337bab993
+  rspec (3.13.2) sha256=206284a08ad798e61f86d7ca3e376718d52c0bc944626b2349266f239f820587
   rspec-benchmark (0.6.0) sha256=1014adb57ec2599a2455c63884229f367a2fff6a63a77fd68ce5d804c83dd6cf
-  rspec-core (3.13.1) sha256=9daa4ff29812e620193ebc8952e032f031fe167a9f6daf7ea3d29dc31d47c868
-  rspec-expectations (3.13.3) sha256=0e6b5af59b900147698ea0ff80456c4f2e69cac4394fbd392fbd1ca561f66c58
-  rspec-mocks (3.13.2) sha256=2327335def0e1665325a9b617e3af9ae20272741d80ac550336309a7c59abdef
+  rspec-core (3.13.7) sha256=c64ff16d9788119805cbc6a3f4b6d87cc22417c2d25976a3330de136896b5469
+  rspec-expectations (3.13.6) sha256=bf538ca6d367ff5b0d85a87fdb5c0c6038f2cd1308a0eeba07476caa02d22f35
+  rspec-mocks (3.13.9) sha256=ea5c7ff3054a6098ca6039aacef80aec69d5a8a3ef80be8fc88337359b672a30
   rspec-parameterized (1.0.2) sha256=b456dec0091924175ac13963e173cdbaa2ab3e1581a405a948addc34e3f3f4c2
   rspec-parameterized-core (1.0.0) sha256=287b494985e79821160af63aba4f91db8dbfa9a21cb200db34ba38f40e16ccc1
   rspec-parameterized-table_syntax (1.0.0) sha256=d7df951eff9c5dd367ca7d5f9ae4853bb7ab7941f9d5b35bba361d112704988c
-  rspec-rails (7.1.1) sha256=e15dccabed211e2fd92f21330c819adcbeb1591c1d66c580d8f2d8288557e331
-  rspec-support (3.13.1) sha256=48877d4f15b772b7538f3693c22225f2eda490ba65a0515c4e7cf6f2f17de70f
+  rspec-rails (8.1.0) sha256=5e6c6a4e7f7d644b56e412d410824f6480c1e5a9c61b8448998236b4a4dbf3be
+  rspec-support (3.13.8) sha256=e4160030309b7e3e9d9863dfe720a35dfcc577162f5402cd68fc8c5258a0ffd6
   rspec_junit_formatter (0.6.0) sha256=40dde674e6ae4e6cc0ff560da25497677e34fefd2338cc467a8972f602b62b15
   rspec_profiling (0.0.9) sha256=6199be2daeaa14bac3d10d704dbb0a8df052cf046332c505603263aea24f7590
   rubocop (1.81.7) sha256=6fb5cc298c731691e2a414fe0041a13eb1beed7bab23aec131da1bcc527af094
@@ -3553,13 +3551,7 @@ CHECKSUMS
   rugged (1.9.6) sha256=c6e45250e51cdf19f6130d050e280ba8d6af475d4c76580f91377a59fe23d3c7
   safe_zip (0.1.0)
   safety_net_attestation (0.5.0) sha256=c8cd01dd550dbe8553862918af6355a04672db11d218ec96104ce3955293f2aa
-  sanitize (7.0.0) sha256=269d1b9d7326e69307723af5643ec032ff86ad616e72a3b36d301ac75a273984
-  sass-embedded (1.77.5) sha256=a2a6adc4ce695ece780f40388d207de396e5091ddd28767440c7907a4501beda
-  sass-embedded (1.77.5-aarch64-linux-gnu) sha256=c84eda6b86669a15695d9a7ddbc7a6e3cb706735d17fe37c5c4e1c584d467534
-  sass-embedded (1.77.5-arm64-darwin) sha256=a6a524aefe8b181c55d5f11c26b2329a06e20de32180f18904fc8488b89bdb36
-  sass-embedded (1.77.5-x86-linux-gnu) sha256=de9255b988ce9866a4734acfcb44f55e73055607e11a1cfa4a0105e5fd6fd928
-  sass-embedded (1.77.5-x86_64-darwin) sha256=228ee25c012e50bef83e433415b20dddaaaa9c01c8c40c4f99669d919f26bfc3
-  sass-embedded (1.77.5-x86_64-linux-gnu) sha256=3000a6b984ea746eac1f0c9a17400134fe76c3d41b33436262ac82b5d153d7b4
+  sanitize (7.0.1) sha256=6dc0d80edab7e5f6bb9036ee001aa8fea000359860c6e53cd909e16321e1ac79
   sawyer (0.9.2) sha256=fa3a72d62a4525517b18857ddb78926aab3424de0129be6772a8e2ba240e7aca
   sd_notify (0.1.1) sha256=cbc7ac6caa7cedd26b30a72b5eeb6f36050dc0752df263452ea24fb5a4ad3131
   securerandom (0.4.1) sha256=cc5193d414a4341b6e225f0cb4446aceca8e50d5e1888743fac16987638ea0b1
@@ -3576,7 +3568,7 @@ CHECKSUMS
   sigdump (0.2.5) sha256=bb706c1cce70458b285d2c3a57121e801ccb79f68be7f7377692eb40b5437242
   signet (0.19.0) sha256=537f3939f57f141f691e6069a97ec40f34fadafc4c7e5ba94edb06cf4350dd31
   simple_po_parser (1.1.6) sha256=122687d44d3de516a0e69e2f383a4180f5015e8c5ed5a7f2258f2b376f64cbf3
-  simplecov (1.3.0) sha256=d9886307863c1ead47657dcbed869bfffd82318808b09014d8f0ff77dcfe7492
+  simplecov (1.3.2) sha256=2a22ec1759f1b8db60881a2e038758956fc69ef93ed669be0bde0678de6d0e85
   simplecov-cobertura (4.0.0) sha256=e4fb3159b1ecea545b44f5452a8611305323e78ad23eae8aed35924d072e01ea
   simplecov-lcov (0.8.0) sha256=0115f31cb7ef5ec4334f5d9382c67fd43de2e5270e21b65bfc693da82dd713c1
   simplecov_json_formatter (0.1.4) sha256=529418fbe8de1713ac2b2d612aa3daa56d316975d307244399fa4838c601b428
@@ -3627,7 +3619,7 @@ CHECKSUMS
   timeout (0.6.1) sha256=78f57368a7e7bbadec56971f78a3f5ecbcfb59b7fcbb0a3ed6ddc08a5094accb
   timfel-krb5-auth (0.8.3) sha256=ab388c9d747fa3cd95baf2cc1c03253e372d8c680adcc543670f4f099854bb80
   tins (1.31.1) sha256=51c4a347c25c630d310cbc2c040ffb84e266c8227f2ade881f1130ee4f9fbecf
-  toml-rb (4.2.1) sha256=e6c40e27905e86a7d38cc252eb4bc12d72c61576c826a358390c30f5de0b9dbb
+  toml-rb (4.2.2) sha256=b41cf36117bafab84c72017697ab49fe49a065e2bcfa6dffb704389fb7b0a60a
   tomlrb (1.3.0) sha256=68666bf53fa70ba686a48a7435ce7e086f5227c58c4c993bd9792f4760f2a503
   toon-ruby (0.1.1) sha256=c0395be95161f3fe2487888b4172cc6ecafdbbbb9aa2a580a0dc2d7563458428
   tpm-key_attestation (0.14.1) sha256=7fd4e4653a7afd0a386632ddfb05d10ecfdd47678299c5e69165bc9ae111193f
@@ -3646,7 +3638,7 @@ CHECKSUMS
   typhoeus (1.4.1) sha256=1c17db8364bd45ab302dc61e460173c3e69835896be88a3df07c206d5c55ef7c
   tzinfo (2.0.6) sha256=8daf828cc77bcf7d63b0e3bdb6caa47e2272dcfaf4fbfe46f8c3a9df087a829b
   uber (0.1.0) sha256=5beeb407ff807b5db994f82fa9ee07cfceaa561dad8af20be880bc67eba935dc
-  undercover (0.8.5) sha256=054a3c77ef3a08a2e8ebcc272a383b7e187fb30b55c2a164ff1643dc2999aaa9
+  undercover (0.9.0) sha256=83c589e62ef331c7e51de2c9751e23f9fe5bf4c7240c1621838256b3a556e2c5
   unf (0.1.4) sha256=4999517a531f2a955750f8831941891f6158498ec9b6cb1c81ce89388e63022e
   unf_ext (0.0.8.2) sha256=90b9623ee359cc4878461c5d2eab7d3d3ce5801a680a9e7ac83b8040c5b742fa
   unicode (0.4.4.5) sha256=42f294bfc8e186d29da89d1f766071505a20a22776168a31bb3408e03fa7a9d7
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
index eb8b381faede..e62f9f2f8cd8 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
@@ -40,10 +40,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g5kbrqvhwlliyrzd2bhc3kdiqm58df0x3w716bs0ygwyjil1gyk";
+      sha256 = "0xibn8b6xv09lgxn0nz6k6rw9sr3lgavr71njnnbh1g6wbrzhhb8";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   actionmailbox = {
     dependencies = [
@@ -62,10 +62,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hf59r6sk0qb5va0ga549rbadcb5n1a2ry8nlkszzcksr6039rx4";
+      sha256 = "135phs2c68nbd0pb5170fsvd2zr4dwl61di46yfr7h4n2rs1vyj5";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   actionmailer = {
     dependencies = [
@@ -84,18 +84,16 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rq4aan18y6gwziabnj1q1486349k1v1i5m7ysv206pqqpavcy7m";
+      sha256 = "17ns67ldz35m84svql6q0jj952jqc0xdhwwm6h0cwrqaqi8nba5k";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   actionpack = {
     dependencies = [
       "actionview"
       "activesupport"
-      "cgi"
       "nokogiri"
-      "racc"
       "rack"
       "rack-session"
       "rack-test"
@@ -111,10 +109,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jp4w493wvfh9246wxk7g00m1a3vmzkvs0rznq62fwvjjdzzwsmn";
+      sha256 = "0qdxmqk9li4l5jg3pr92g5v6zmcjv7lgdd2720am8a8r86la15jv";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   actiontext = {
     dependencies = [
@@ -133,16 +131,15 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qs350j3zm7sd6xxn61d93mv3lx1ravbjqja12c7nd7a0zs1h52v";
+      sha256 = "1wfp996pb2rkmg6jya7h301ppy6m4kg8mm3dx1mzaa58msgkskyy";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   actionview = {
     dependencies = [
       "activesupport"
       "builder"
-      "cgi"
       "erubi"
       "rails-dom-testing"
       "rails-html-sanitizer"
@@ -156,10 +153,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z7zy6ibfpsdj9jbdm54bx3ws4dszcq7qa564jn645rr8dlbh6fy";
+      sha256 = "1aqw4jp7a3vw98hmzz00cxxsfi06vqsw1wcv1pd5wmas2r58pflb";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   activejob = {
     dependencies = [
@@ -174,10 +171,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n3fiwm1x3dxwj36n9pspd2bgffyw28ys9yd36hjvf3iwdy25i0b";
+      sha256 = "13k1wgqcbsqrm6b3v5hwlj5vys5c56r6587sbwhmz3fpbd2wqq3k";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   activemodel = {
     dependencies = [ "activesupport" ];
@@ -189,10 +186,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l60a6mqx1wgp15ki1cp68djci0czgrikpydii5bd877hndqdq9r";
+      sha256 = "0xgk2pvbwn3m8vxbpq864rjzjapa3pbch34x693nylf13mnziawa";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   activerecord = {
     dependencies = [
@@ -208,10 +205,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pd0f1hy6rvyanmrklqir33xq0jb2my4jajz7hc38nysfpi175dq";
+      sha256 = "052x0m33pnwcg8148kxpxv92bm5akli7qa522ybcm8lkhhlckazj";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   activerecord-gitlab = {
     dependencies = [ "activerecord" ];
@@ -239,10 +236,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1azzbpfp726yigwzmj8g2jji149wisnwrgb86zix6mk25sj4w8hb";
+      sha256 = "0i0x9j74nj0f08m1yg59bkxd0j6bcp07hljfxk1xvr8akf5m8v2m";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   activesupport = {
     dependencies = [
@@ -257,6 +254,7 @@ src: {
       "minitest"
       "securerandom"
       "tzinfo"
+      "uri"
     ];
     groups = [
       "default"
@@ -267,10 +265,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0d6bhg9cim83g8cypjd7cms45ng4p9ga69v26i3vp823d98yvsqi";
+      sha256 = "1lfdgg2sc9ymzsy37nq2in0pyp0gklx0xbnm0f511j1w2g1wwfk7";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   addressable = {
     dependencies = [ "public_suffix" ];
@@ -730,6 +728,20 @@ src: {
     };
     version = "4.12.0";
   };
+  az-identity = {
+    dependencies = [
+      "base64"
+      "faraday"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ydk82ncrn8l6hv468vky1rgb5iasys3iwn7i0a5fgvfai9n7sdy";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
   babosa = {
     groups = [ "default" ];
     platforms = [ ];
@@ -937,10 +949,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06xz31vjlw3drpl27csk8q9ymi8ay0f85mb356h79kg62mq275na";
+      sha256 = "1qk4l833mslv3bnazhj8mi1yf9gawbxnzmf14y337shkiw7xjnsv";
       type = "gem";
     };
-    version = "1.26.0";
+    version = "1.26.1";
   };
   browser = {
     groups = [ "default" ];
@@ -979,10 +991,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hn5nysivwlzwgwgh3m97kzjgfy8g7nl82b2pahdj0xqnrg91fdl";
+      sha256 = "0lxbp93zhjzmg3kbcli7y5blpv1g2pn083ra5ap3zky99761i173";
       type = "gem";
     };
-    version = "8.0.8";
+    version = "8.3.1";
   };
   byebug = {
     groups = [
@@ -1400,15 +1412,16 @@ src: {
     groups = [
       "default"
       "development"
+      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pfl5c0pyqaparxaqxi6s4gfl21bdldwiawrc0aknyvflli60lfw";
+      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
       type = "gem";
     };
-    version = "1.0.6";
+    version = "1.0.8";
   };
   creole = {
     groups = [ "default" ];
@@ -1636,10 +1649,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01fdj3c39whf7xhpb93c0pabihrw849d50s91xczp3pj0hvrxldd";
+      sha256 = "0yfxvc64sjzwvjph4cacsynwg6awrvpi0sxcizp1fhxvdd4n996j";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   derailed_benchmarks = {
     dependencies = [
@@ -1751,7 +1764,10 @@ src: {
     version = "1.5.0";
   };
   diff_match_patch = {
-    groups = [ "default" ];
+    groups = [
+      "default"
+      "monorepo"
+    ];
     platforms = [ ];
     source = {
       path = "${src}/vendor/gems/diff_match_patch";
@@ -1797,10 +1813,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02yrqnzjj5b7gq3qa4k8iajw2kwr7h3fh21ds15ljd6ibcij1lg6";
+      sha256 = "11pchqkzd0jp5alh0554yqybnhr3bj2jdghqal3prsn22mwch7v9";
       type = "gem";
     };
-    version = "5.9.3";
+    version = "5.9.9";
   };
   doorkeeper-device_authorization_grant = {
     dependencies = [ "doorkeeper" ];
@@ -2140,20 +2156,6 @@ src: {
     };
     version = "1.13.1";
   };
-  escape_utils = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "029c7kynhkxw8fgq9q171xi68ajfqrb22r7drvkar018j8871yyz";
-      type = "gem";
-    };
-    version = "1.3.0";
-  };
   et-orbi = {
     dependencies = [ "tzinfo" ];
     groups = [ "default" ];
@@ -2180,15 +2182,16 @@ src: {
     dependencies = [ "logger" ];
     groups = [
       "default"
+      "development"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gj6h2r9ylkmz9wjlf6p04d3hw99qfnf0wb081lzjx3alk13ngfq";
+      sha256 = "14qwz5qsrnzcf1xkc05gkjjbih1g19lx82l0vnavya7zkd8i9m2n";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.8.0";
   };
   execjs = {
     groups = [ "default" ];
@@ -2225,21 +2228,6 @@ src: {
     };
     version = "0.9.0";
   };
-  extended-markdown-filter = {
-    dependencies = [ "html-pipeline" ];
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0f7isjr3vpvmyc3arqcgn1fc69axxd73xk87nk31ibpv15sfzvn8";
-      type = "gem";
-    };
-    version = "0.7.0";
-  };
   factory_bot = {
     dependencies = [ "activesupport" ];
     groups = [
@@ -2768,24 +2756,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iyl3z8xj0wd7f3jc5zy2hp14wya5zhkknnflcc1x72s1jbfly7h";
-      type = "gem";
-    };
-    version = "1.0.2";
-  };
-  gemoji = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vgklpmhdz98xayln5hhqv4ffdyrglzwdixkn5gsk9rj94pkymc0";
+      sha256 = "0rj9zx94jsnb9pp6chcy6806a9lnbvqv4jdc15xccb4dgm93wj91";
       type = "gem";
     };
-    version = "3.0.1";
+    version = "1.2.1";
   };
   get_process_mem = {
     dependencies = [ "ffi" ];
@@ -2858,10 +2832,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1amfc5zgl3jqdf8ci7amsrw4lhx89hw7i0h75nmsrah5ri635cd3";
+      sha256 = "046g2qyrsyry1pqx3b50rdrc5wgz0iqask5lfw2dzcfh068rb46i";
       type = "gem";
     };
-    version = "19.4.2";
+    version = "19.5.2";
   };
   gitlab = {
     dependencies = [
@@ -2937,10 +2911,15 @@ src: {
   };
   gitlab-banzai = {
     dependencies = [
+      "actionview"
       "activesupport"
+      "addressable"
+      "gitlab-diff"
+      "gitlab-utils"
       "html-pipeline"
       "nokogiri"
       "re2"
+      "sanitize"
     ];
     groups = [ "monorepo" ];
     platforms = [ ];
@@ -3067,10 +3046,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wih80lp24za5bvdlpgq0gs84nsvh74wgkrpmg1mbc8spw07p2qb";
+      sha256 = "1gz3kqr3bn0j95z8ljdaycm4zg49ws16mwigvlzfya8qk7ph65cl";
       type = "gem";
     };
-    version = "4.12.0";
+    version = "4.14.0";
   };
   gitlab-database-data_isolation = {
     dependencies = [ "activerecord" ];
@@ -3082,6 +3061,15 @@ src: {
     };
     version = "0.1.0";
   };
+  gitlab-declarative_enum = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      path = "${src}/gems/gitlab-declarative_enum";
+      type = "path";
+    };
+    version = "0.1.0";
+  };
   gitlab-deploy-driver-argo-rollouts = {
     groups = [ "default" ];
     platforms = [ ];
@@ -3091,6 +3079,20 @@ src: {
     };
     version = "0.7.0";
   };
+  gitlab-diff = {
+    dependencies = [
+      "activesupport"
+      "diff_match_patch"
+      "gitlab-utils"
+    ];
+    groups = [ "monorepo" ];
+    platforms = [ ];
+    source = {
+      path = "${src}/gems/gitlab-diff";
+      type = "path";
+    };
+    version = "0.1.0";
+  };
   gitlab-duo-workflow-service-client = {
     dependencies = [ "grpc" ];
     groups = [ "default" ];
@@ -3099,14 +3101,15 @@ src: {
       path = "${src}/vendor/gems/gitlab-duo-workflow-service-client";
       type = "path";
     };
-    version = "0.13";
+    version = "0.16";
   };
   gitlab-email_handler = {
-    groups = [ "monorepo" ];
+    groups = [ "default" ];
     platforms = [ ];
     source = {
-      path = "${src}/gems/gitlab-email_handler";
-      type = "path";
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "087m9s8dsygd803mzqw8c79d6qrdghnwh7zhdwwkbcspip02f9c3";
+      type = "gem";
     };
     version = "0.1.0";
   };
@@ -3154,10 +3157,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n7a980f9xha5yj6n734nq8836b78c9q7n2qdhhw5kydfwlw5sfn";
+      sha256 = "044mpnp5h6jawhil1xn75aisrhi5lxwchcnp5d5n1ly34i1vj74x";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.2.0";
   };
   gitlab-glfm-markdown = {
     dependencies = [ "rb_sys" ];
@@ -3165,10 +3168,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0imfwy8prk6awkfvx5kvm7jgibi6nd419449ixh6wkck194kr1ah";
+      sha256 = "1ckmab6ysjq34g8jniywx5anjnkz7y660law6j1fvqrrr0yxshb3";
       type = "gem";
     };
-    version = "0.0.45";
+    version = "0.0.48";
   };
   gitlab-grape-openapi = {
     dependencies = [
@@ -3268,10 +3271,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02kzxqqhyxg207br0z77p6m806xknh9wgnzb7gnxpj3ljnw9d38l";
+      sha256 = "1l1bhqg3kv1yyl4gkjj5psj11ap1hankkr255y33h5qaqgc6pkv2";
       type = "gem";
     };
-    version = "5.5.0";
+    version = "5.8.0";
   };
   gitlab-license = {
     groups = [ "default" ];
@@ -3347,10 +3350,29 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fp15dkhcq63qra3svxxcslk2gxvs6l72pc8zfxc82rqhlrm9646";
+      sha256 = "0d1aw1r1l6j45pc8afw48sa9f51a295mybc31rrlymmckfj3a4pr";
       type = "gem";
     };
-    version = "0.156.0";
+    version = "1.2.1";
+  };
+  gitlab-platform-core = {
+    groups = [ "monorepo" ];
+    platforms = [ ];
+    source = {
+      path = "${src}/gems/gitlab-platform-core";
+      type = "path";
+    };
+    version = "0.1.0";
+  };
+  gitlab-platform-database = {
+    dependencies = [ "activerecord" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      path = "${src}/gems/gitlab-platform-database";
+      type = "path";
+    };
+    version = "0.1.0";
   };
   gitlab-policy-store = {
     dependencies = [ "gitlab-glaz" ];
@@ -3475,10 +3497,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hdikl196n02bwh6vx4dlqwbwi7bxw6nh24yycjijjxkfydp4kcf";
+      sha256 = "0qakvm35m3m1p3pmri75knkkaqf1lxrf7vr0h7vl29kscxxawv3y";
       type = "gem";
     };
-    version = "0.46.0";
+    version = "0.47.0";
   };
   gitlab-security_report_schemas = {
     dependencies = [
@@ -3539,10 +3561,11 @@ src: {
     ];
     platforms = [ ];
     source = {
-      path = "${src}/gems/gitlab-test-balancing";
-      type = "path";
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "10kadvypgsi3a0f2bl7cfa75mfs6y50hdc6xs97brgfphlpplbcr";
+      type = "gem";
     };
-    version = "0.1.0";
+    version = "0.2.0";
   };
   gitlab-topology-service-client = {
     dependencies = [
@@ -3567,6 +3590,7 @@ src: {
       "nokogiri"
       "oj"
       "rake"
+      "re2"
       "toml-rb"
       "yajl-ruby"
     ];
@@ -3628,10 +3652,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mi4d1n1jrylmsixj819chjlkcy89spvmja7lq1xxma6834z1bwf";
+      sha256 = "06z9bpbkqzqvfw5gyl771rm3k1mijhcgyr6d9h2yi3wly7i0nznk";
       type = "gem";
     };
-    version = "3.22.1";
+    version = "3.23.1";
   };
   gitlab_query_language = {
     dependencies = [ "rb_sys" ];
@@ -3639,10 +3663,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fsdpdb7scadaqimng4k7p78a7wh27cw50wnfywhb4ywn65bjkr9";
+      sha256 = "1q0c2dxp6v224vnj5ys303if0x46fvyx6c1cf9vbff5ng3lynkmz";
       type = "gem";
     };
-    version = "0.41.0";
+    version = "0.42.0";
   };
   globalid = {
     dependencies = [ "activesupport" ];
@@ -3729,10 +3753,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lqqimqjwhq6f816p2xj31lg57lzkgnlhvfycc1871736rhfanjs";
+      sha256 = "022ckadzrxacli1ypxsdam5rnzmz5rgl9nshc7s0rf5ksr8any0p";
       type = "gem";
     };
-    version = "0.100.0";
+    version = "0.119.0";
   };
   google-apis-container_v1beta1 = {
     dependencies = [ "google-apis-core" ];
@@ -3974,10 +3998,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c0kmp1mk4wzx4l21r8fzka18cr0894hh113x45xah7xz25w1hz2";
+      sha256 = "0g2dgbpnnfriqn5ryv5z2z5wc9wqi35n8lrk86wb9w9svbmz5nqh";
       type = "gem";
     };
-    version = "1.62.0";
+    version = "1.62.1";
   };
   google-cloud-storage_transfer = {
     dependencies = [
@@ -4154,50 +4178,20 @@ src: {
     };
     version = "2.1.0";
   };
-  grape-swagger = {
-    dependencies = [ "grape" ];
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0nz3mvj2pks1xljd5wx188h2dyzyvg3ggf9i0d7a5g5gxcdkay9j";
-      type = "gem";
-    };
-    version = "2.1.4";
-  };
-  grape-swagger-entity = {
-    dependencies = [
-      "grape-entity"
-      "grape-swagger"
-    ];
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0zdkd4vranfylcsd6c0i133jg77zwfj2f2lzkmdw256x3j0l8888";
-      type = "gem";
-    };
-    version = "0.7.1";
-  };
   grape_logging = {
     dependencies = [
       "grape"
       "rack"
+      "zeitwerk"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04ryg7m4nfszkcfiyl8wmicnlzihpvg6i1jh438ibpwnrs2djqkv";
+      sha256 = "12p9cbifqf6d49l2kpi318lq2dpgqgjgj5gpvv38pjc98spbj7rp";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "3.0.1";
   };
   graphlyte = {
     groups = [ "test" ];
@@ -4228,30 +4222,6 @@ src: {
     };
     version = "2.6.10";
   };
-  graphql-docs = {
-    dependencies = [
-      "commonmarker"
-      "escape_utils"
-      "extended-markdown-filter"
-      "gemoji"
-      "graphql"
-      "html-pipeline"
-      "logger"
-      "ostruct"
-      "sass-embedded"
-    ];
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "026y68zsfds326gqpp6d4yww9c3lid3xgpk5jbgillwza8j1gm24";
-      type = "gem";
-    };
-    version = "5.2.0";
-  };
   grpc = {
     dependencies = [
       "google-protobuf"
@@ -4369,10 +4339,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pln2rk28z4yvfpsl56hprhzla77xapppwnlbfc2n6lk8bzjnq6w";
+      sha256 = "0pf6pjkijanwba25wam4iw0yjbw0n7wsylsy3rkfkrv0705lhpm1";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.5.0";
   };
   haml = {
     dependencies = [
@@ -4687,10 +4657,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18p36afpxjb0qx4gf0kkmfcw35h84q135k72ifdngm6scsqviydc";
+      sha256 = "0ml1yn20ydk03p0zq8i4adwa2q0yihq0bzvf6vhrv3dhdga67adx";
       type = "gem";
     };
-    version = "2.12.4";
+    version = "2.12.5";
   };
   ice_cube = {
     groups = [ "default" ];
@@ -4702,22 +4672,6 @@ src: {
     };
     version = "0.16.4";
   };
-  imagen = {
-    dependencies = [ "parser" ];
-    groups = [
-      "coverage"
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jz2750ildym7bfppx143zik7n576mpzrsqm4slxnxw80w9fk7rn";
-      type = "gem";
-    };
-    version = "0.2.0";
-  };
   invisible_captcha = {
     dependencies = [ "rails" ];
     groups = [ "default" ];
@@ -4953,6 +4907,20 @@ src: {
     };
     version = "1.1.2";
   };
+  junit_merge = {
+    dependencies = [ "nokogiri" ];
+    groups = [
+      "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wi9b4j3rp1abfpn9acfgvvy06nc3f56nfyiiddn4v6pqmwpgiji";
+      type = "gem";
+    };
+    version = "0.1.2";
+  };
   jwt = {
     dependencies = [ "base64" ];
     groups = [
@@ -5036,10 +5004,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19hicmwzckwjrdjzl7xmvmrp5slm9b95rfipxbdysggvl2g3lman";
+      sha256 = "0ra98vn2jsziwwfjjz0vgp8r05z5brp2kzw0llb5hk719yz1hzb5";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.6.0";
   };
   knapsack = {
     dependencies = [ "rake" ];
@@ -5339,10 +5307,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "062r891hxis58j5q735kk9sj5srxx0rv813f8m95bilsjm3gf1r0";
+      sha256 = "0p0qn2srqbak6x75qp2igv0bfcijb46m6q7m1pl7sancy3p18psl";
       type = "gem";
     };
-    version = "2.25.2";
+    version = "2.25.3";
   };
   lookbook = {
     dependencies = [
@@ -5576,16 +5544,18 @@ src: {
   };
   minitest = {
     groups = [
+      "default"
       "development"
+      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0icglrhghgwdlnzzp4jf76b0mbc71s80njn5afyfjn4wqji8mqbq";
+      sha256 = "1mbpz92ml19rcxxfjrj91gmkif9khb1xpzyw38f81rvglgw1ffrd";
       type = "gem";
     };
-    version = "5.11.3";
+    version = "5.27.0";
   };
   mixlib-cli = {
     groups = [ "default" ];
@@ -5693,19 +5663,14 @@ src: {
     version = "2.2.3";
   };
   mustermann = {
-    dependencies = [ "ruby2_keywords" ];
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08ma2fmxlm6i7lih4mc3har2fzsbj1pl4hhva65kljf6nfvdryl5";
+      sha256 = "01yb566xjxx24vakjq4p1mn4bsa5mi9mcg56jghhpn11plpskkli";
       type = "gem";
     };
-    version = "3.0.4";
+    version = "4.0.1";
   };
   mustermann-grape = {
     dependencies = [ "mustermann" ];
@@ -5973,10 +5938,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
+      sha256 = "1f4jz6yhzj7i8gl2zif4pld2plxalkf6pcbp4y3qzcacql3lbsdb";
       type = "gem";
     };
-    version = "1.19.4";
+    version = "1.19.7";
   };
   notiffany = {
     dependencies = [
@@ -7287,10 +7252,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1781qpj1mip1llq3jfbf0q7gk4mshar33afg6610qncb3gxz1fg9";
+      sha256 = "118w09wvy4s7jykv5b7j5ac9nkx158g853lh2mqclx1q3l344a0w";
       type = "gem";
     };
-    version = "16.0.0";
+    version = "17.0.0";
   };
   parallel = {
     groups = [
@@ -7745,10 +7710,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "175ni9qsai9x2ykwvdbd5dzfyncaxpyn6dhjxjw70iq60xz9vzm8";
+      sha256 = "1f50dnz6mq02c698fx5f5xwhcgv43v19g9qswbnkd77j5n7wvcx5";
       type = "gem";
     };
-    version = "2.2.23";
+    version = "2.2.25";
   };
   rack-attack = {
     dependencies = [ "rack" ];
@@ -7785,10 +7750,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19fi42hi9l474ki89y6cs8vrpfmc1h8zpd02iwjy4hw0a1yahfn7";
+      sha256 = "0cn6a9v8nry9fx4zrzp1xakfp2n5xv5075j90q56m20k7zvjrq23";
       type = "gem";
     };
-    version = "2.2.1";
+    version = "2.3.0";
   };
   rack-protection = {
     dependencies = [ "rack" ];
@@ -7807,10 +7772,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12jw7401j543fj8cc83lmw72d8k6bxvkp9rvbifi88hh01blnsj4";
+      sha256 = "02zz3ym580wa317snbcq3d70nfrysbvjs3bigrj5k73dpqvnli0y";
       type = "gem";
     };
-    version = "0.7.7";
+    version = "0.8.3";
   };
   rack-session = {
     dependencies = [ "rack" ];
@@ -7889,10 +7854,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "155skqkjrckvzj1qy37lrnafrillc47qhf3l80g3zvw100ba1h4n";
+      sha256 = "02m9vln3nwbr4rac3b2666dx13qgcsfal30j9mgn5gvfp7q0dgw4";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   rails-controller-testing = {
     dependencies = [
@@ -7943,10 +7908,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "128y5g3fyi8fds41jasrr4va1jrs7hcamzklk1523k7rxb64bc98";
+      sha256 = "0914z9493y3bjhm1c5hn4yp8djqlfma3qiw24a7gqfb6g9dz87m2";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.7.2";
   };
   rails-i18n = {
     dependencies = [
@@ -7957,16 +7922,15 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jiiv5ni1jrk15g572wc0l1ansbx6aqqsp2mk0pg9h18mkh1dbpg";
+      sha256 = "1wvcbdslb5gfvs9dw7kscd9da3xfyr3mdh1w4a28vwmy19ngvmaj";
       type = "gem";
     };
-    version = "7.0.10";
+    version = "8.1.0";
   };
   railties = {
     dependencies = [
       "actionpack"
       "activesupport"
-      "cgi"
       "irb"
       "rackup"
       "rake"
@@ -7982,10 +7946,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0np1m8xqb4wbzwpg66yjnqjban0di92lbjzcrgnwwhq2w4z3k8xf";
+      sha256 = "19lzj5mncy8r8w4jmicgib8pd0qyyrqrqrggv5yqifd16k0s4hsb";
       type = "gem";
     };
-    version = "7.2.3.1";
+    version = "8.0.5.2";
   };
   rainbow = {
     groups = [
@@ -8227,6 +8191,20 @@ src: {
     };
     version = "0.30.1";
   };
+  redis-cloud-auth = {
+    dependencies = [
+      "logger"
+      "redis-client"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1dn3n5cr869fcy5gm4c8mrf05x2rw32n74v525i5pzakcyakdr8y";
+      type = "gem";
+    };
+    version = "0.1.1";
+  };
   redis-cluster-client = {
     dependencies = [ "redis-client" ];
     groups = [ "default" ];
@@ -8523,16 +8501,15 @@ src: {
     groups = [
       "default"
       "development"
-      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14xrp8vq6i9zx37vh0yp4h9m0anx9paw200l1r5ad9fmq559346l";
+      sha256 = "11q5hagj6vr694innqj4r45jrm8qcwvkxjnphqgyd66piah88qi0";
       type = "gem";
     };
-    version = "3.13.0";
+    version = "3.13.2";
   };
   rspec-benchmark = {
     dependencies = [
@@ -8555,16 +8532,15 @@ src: {
     groups = [
       "default"
       "development"
-      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0s688wfw77fjldzayvczg8bgwcgh6bh552dw7qcj1rhjk3r4zalx";
+      sha256 = "0saldf4kdq8d6fipcnfjq8bj9hkwv2vg98y6rc2rh4c8jxnz2ky6";
       type = "gem";
     };
-    version = "3.13.1";
+    version = "3.13.7";
   };
   rspec-expectations = {
     dependencies = [
@@ -8574,16 +8550,15 @@ src: {
     groups = [
       "default"
       "development"
-      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n3cyrhsa75x5wwvskrrqk56jbjgdi2q1zx0irllf0chkgsmlsqf";
+      sha256 = "0d9gs81alv270yxfx8082g6z4f301ifdnzx8hl6mpzv7sfk8qlxz";
       type = "gem";
     };
-    version = "3.13.3";
+    version = "3.13.6";
   };
   rspec-mocks = {
     dependencies = [
@@ -8593,16 +8568,15 @@ src: {
     groups = [
       "default"
       "development"
-      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vxxkb2sf2b36d8ca2nq84kjf85fz4x7wqcvb8r6a5hfxxfk69r3";
+      sha256 = "0c1acydkadw3r27vx07glfldasgc1bwcxairc359hq2a0prpyp7a";
       type = "gem";
     };
-    version = "3.13.2";
+    version = "3.13.9";
   };
   rspec-parameterized = {
     dependencies = [
@@ -8671,25 +8645,24 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cg3ay2jin7jv20carhx3icv3gnwka0hqcr15zcjy7i1xnmwqpg1";
+      sha256 = "1gpkvfjb8dl2k54886y6m7jw30349y111m0jwib4nr3xgx76lv2y";
       type = "gem";
     };
-    version = "7.1.1";
+    version = "8.1.0";
   };
   rspec-support = {
     groups = [
       "default"
       "development"
-      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03z7gpqz5xkw9rf53835pa8a9vgj4lic54rnix9vfwmp2m7pv1s8";
+      sha256 = "1mpzl1c5537wd36h4m1g2rvwbz2xlchfgpv3k2fkwzlv60q005p4";
       type = "gem";
     };
-    version = "3.13.1";
+    version = "3.13.8";
   };
   rspec_junit_formatter = {
     dependencies = [ "rspec-core" ];
@@ -9055,32 +9028,17 @@ src: {
       "crass"
       "nokogiri"
     ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "111r4xdcf6ihdnrs6wkfc6nqdzrjq0z69x9sf83r7ri6fffip796";
-      type = "gem";
-    };
-    version = "7.0.0";
-  };
-  sass-embedded = {
-    dependencies = [
-      "google-protobuf"
-      "rake"
-    ];
     groups = [
       "default"
-      "development"
-      "test"
+      "monorepo"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmy052pm46781s7ca6x3l4yb5p3glh8sf201xwcwpk9rv2av9m2";
+      sha256 = "0ydcw4hn7q89v4yfbik0k0sh187ym0d01vinj2xzdrdpv87dih3d";
       type = "gem";
     };
-    version = "1.77.5";
+    version = "7.0.1";
   };
   sawyer = {
     dependencies = [
@@ -9324,10 +9282,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14klzvf7gzzhv0a91c08i0qq5zgzkf3fvjvxcm3ss7iwhq3n726r";
+      sha256 = "118fdpg7h1ny1fz6kmiyz6gccvwmb23h6bhsi1hdpf7ib4byq8ia";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.3.2";
   };
   simplecov-cobertura = {
     dependencies = [
@@ -10022,10 +9980,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fwx1gggac0c75ca69n8fqawcwidq55ynln2ik9sg1jyj0khxi76";
+      sha256 = "02m6n2vryf04nzznvymww9js0jgy96mrfxh1f96biyms2xhz675l";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   tomlrb = {
     groups = [ "default" ];
@@ -10285,8 +10243,8 @@ src: {
     dependencies = [
       "base64"
       "benchmark"
-      "bigdecimal"
-      "imagen"
+      "erubi"
+      "prism"
       "rainbow"
       "rugged"
       "simplecov"
@@ -10299,10 +10257,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1adak4lxqhqnzxja3hjm1frpy63y7cw2l9ycxgla421sxxvkqjh5";
+      sha256 = "1ig2asjv6ml2hchic314qzs5pzpr4cg7bjg23pjwfcgk5vk8kic3";
       type = "gem";
     };
-    version = "0.8.5";
+    version = "0.9.0";
   };
   unf = {
     dependencies = [ "unf_ext" ];
diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py
index 042cd13f4c34..2e75739fd949 100755
--- a/pkgs/by-name/gi/gitlab/update.py
+++ b/pkgs/by-name/gi/gitlab/update.py
@@ -123,7 +123,6 @@ class GitLabRepo:
             version=self.rev2version(rev),
             repo_hash=self.get_git_hash(rev),
             yarn_hash=self.get_yarn_hash(rev),
-            frontend_islands_yarn_hash=self.get_yarn_hash(rev, "/ee/frontend_islands/yarn.lock"),
             owner=self.owner,
             repo=self.repo,
             rev=rev,
