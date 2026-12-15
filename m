From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitlab: fix build for 19.6.4
Date: Tue, 15 Dec 2026 06:05:10 +0000
Message-ID: <602647.patch.dc666156fde6@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647/commits/dc666156fde6d89323265fcaf9b54460554c6ac4
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Gemini 4
---
 .../remove-hardcoded-locations.patch          | 13 -------
 pkgs/by-name/gi/gitlab/package.nix            | 38 +++++--------------
 2 files changed, 10 insertions(+), 41 deletions(-)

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
 
