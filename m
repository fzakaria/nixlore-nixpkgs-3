From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gitlab-shell: build Go make_necessary_dirs binary
Date: Tue, 15 Dec 2026 06:05:11 +0000
Message-ID: <602647.patch.4e1e27297bc7@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647/commits/4e1e27297bc7e410b7c08d80480cfb3c3a81c749
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215060511.WfsYc2Nck9sF5SNRnX1HZ4W1nwZ037f5owlcIBcwu2A@z>

Assisted-by: Google Gemini 4
---
 pkgs/by-name/gi/gitlab-shell/package.nix      |  7 ++--
 .../remove-hardcoded-locations.patch          | 37 ++++++++++++-------
 2 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-shell/package.nix b/pkgs/by-name/gi/gitlab-shell/package.nix
index 211222a13e83..e3d4696cb8b0 100644
--- a/pkgs/by-name/gi/gitlab-shell/package.nix
+++ b/pkgs/by-name/gi/gitlab-shell/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitLab,
   buildGoModule,
-  ruby,
   libkrb5,
 }:
 
@@ -19,7 +18,6 @@ buildGoModule (finalAttrs: {
   };
 
   buildInputs = [
-    ruby
     libkrb5
   ];
 
@@ -35,10 +33,13 @@ buildGoModule (finalAttrs: {
     "cmd/gitlab-shell-check"
     "cmd/gitlab-shell-authorized-principals-check"
     "cmd/gitlab-shell-authorized-keys-check"
+    "support/make_necessary_dirs"
   ];
 
   postInstall = ''
-    cp -r "$NIX_BUILD_TOP/source"/{support,VERSION} $out/
+    mkdir -p $out/support
+    mv $out/bin/make_necessary_dirs $out/support/
+    cp "$NIX_BUILD_TOP/source"/VERSION $out/
   '';
   doCheck = false;
 
diff --git a/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch
index 9878b8203d0f..217d7ce9ac8d 100644
--- a/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch
+++ b/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch
@@ -33,16 +33,27 @@ index 6758561e42..f1aaecaf14 100644
  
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
+diff --git a/support/make_necessary_dirs/main.go b/support/make_necessary_dirs/main.go
+--- a/support/make_necessary_dirs/main.go
++++ b/support/make_necessary_dirs/main.go
+@@ -17,7 +17,7 @@ import (
+ 
+ const (
+ 	programName    = "support/make_necessary_dirs"
+-	configFileName = "config.yml"
++	configFileName = "shell-config.yml"
+ )
+ 
+ var chmod = os.Chmod
+@@ -113,10 +113,7 @@ func keyDirectory(authFile string) string {
+ }
+ 
+ func rootDir() (string, error) {
+-	if root := os.Getenv("GITLAB_SHELL_DIR"); root != "" {
+-		return root, nil
+-	}
+-	return os.Getwd()
++	return "/run/gitlab", nil
+ }
+ 
+ func readAuthFile(path string) (string, error) {
