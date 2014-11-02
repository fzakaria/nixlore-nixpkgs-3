From: "Thomas Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Use default host name for gitlab.
Date: Sun, 02 Nov 2014 23:33:35 +0000
Message-ID: <4796.patch.b8df780e6494@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796/commits/b8df780e6494a5ccc70746c66492d90da4f680c3
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix                  | 8 ++++++++
 pkgs/applications/version-management/gitlab/default.nix | 1 +
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 8857163af0cb..13837d89295d 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -89,6 +89,12 @@ in {
         default = "example@example.org";
         description = "The source address for emails sent by gitlab.";
       };
+
+      host = mkOption {
+        type = types.str;
+        default = config.networking.hostName;
+        description = "The gitlab host name. Used e.g. for copy-paste URLs.";
+      };
     };
   };
 
@@ -135,6 +141,7 @@ in {
       environment.GITLAB_EMAIL_FROM = "${cfg.emailFrom}";
       environment.GITLAB_SHELL_CONFIG_PATH = "${cfg.stateDir}/shell/config.yml";
       environment.GITLAB_SHELL_SECRET_PATH = "${cfg.stateDir}/config/gitlab_shell_secret";
+      environment.GITLAB_HOST = "${cfg.host}";
       environment.RAILS_ENV = "production";
       path = with pkgs; [
         config.services.postgresql.package
@@ -165,6 +172,7 @@ in {
       environment.GITLAB_SHELL_HOOKS_PATH = "${cfg.stateDir}/shell/hooks";
       environment.BUNDLE_GEMFILE = "${pkgs.gitlab}/share/gitlab/Gemfile";
       environment.GITLAB_EMAIL_FROM = "${cfg.emailFrom}";
+      environment.GITLAB_HOST = "${cfg.host}";
       environment.RAILS_ENV = "production";
       path = with pkgs; [
         config.services.postgresql.package
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index f05da10a7892..1c4604d8fbe2 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -79,6 +79,7 @@ in stdenv.mkDerivation rec {
     # NB careful with indendation when replacing: yml is whitespace-sensitive.
     substituteInPlace config/gitlab.yml --replace "# user: git" "user: gitlab"
     substituteInPlace config/gitlab.yml --replace "bin_path: /usr/bin/git" "bin_path: ${git}/bin/git"
+    substituteInPlace config/gitlab.yml --replace "host: localhost" "host: <%= ENV['GITLAB_HOST'] %>"
   '';
 
   meta = with stdenv.lib; {
