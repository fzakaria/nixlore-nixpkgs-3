From: "Thomas Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Add backupPath option.
Date: Sun, 02 Nov 2014 23:33:38 +0000
Message-ID: <4796.patch.50e9ced31d95@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796/commits/50e9ced31d9555aaa40dc2616e606cfee0130b7d
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix                  | 7 +++++++
 pkgs/applications/version-management/gitlab/default.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index fd752fa707ca..a35425d66218 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -57,6 +57,7 @@ let
           --set GITLAB_SHELL_CONFIG_PATH "${cfg.stateDir}/shell/config.yml"\
           --set GITLAB_SHELL_SECRET_PATH "${cfg.stateDir}/config/gitlab_shell_secret"\
           --set GITLAB_HOST "${cfg.host}"\
+          --set GITLAB_BACKUP_PATH"${cfg.backupPath}"\
           --set RAILS_ENV "production"
     '';
   };
@@ -85,6 +86,12 @@ in {
         description = "The state directory, logs are stored here.";
       };
 
+      backupPath = mkOption {
+        type = types.str;
+        default = cfg.stateDir + "/backup";
+        description = "Path for backups.";
+      };
+
       databaseHost = mkOption {
         type = types.str;
         default = "127.0.0.1";
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 1c4604d8fbe2..2f878dc45ccc 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -80,6 +80,7 @@ in stdenv.mkDerivation rec {
     substituteInPlace config/gitlab.yml --replace "# user: git" "user: gitlab"
     substituteInPlace config/gitlab.yml --replace "bin_path: /usr/bin/git" "bin_path: ${git}/bin/git"
     substituteInPlace config/gitlab.yml --replace "host: localhost" "host: <%= ENV['GITLAB_HOST'] %>"
+    substituteInPlace config/gitlab.yml --replace "path: \"tmp/backups\"" "path: <%= ENV['GITLAB_BACKUP_PATH'] %>"
   '';
 
   meta = with stdenv.lib; {
