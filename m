From: "Thomas Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Move from substituteInPlace to a patch.
Date: Sun, 02 Nov 2014 23:33:39 +0000
Message-ID: <4796.patch.9bf3c8aafaa0@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796/commits/9bf3c8aafaa0729c6a3f4ef954894d2cca586b77
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix sendmail location in the same patch.
---
 .../version-management/gitlab/default.nix     |  25 ++--
 .../gitlab/remove-hardcoded-locations.patch   | 109 ++++++++++++++++++
 2 files changed, 116 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 2f878dc45ccc..2d6dbc33146a 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -22,6 +22,13 @@ in stdenv.mkDerivation rec {
   # cmake is required by a build depdenceny, not the main binary:
   dontUseCmakeConfigure = true;
 
+  patches = [
+    ./remove-hardcoded-locations.patch
+  ];
+  postPatch = ''
+    mv config/gitlab.yml.example config/gitlab.yml
+  '';
+
   installPhase = ''
     mkdir -p $out/share/gitlab
     cp -R . $out/share/gitlab
@@ -65,24 +72,6 @@ in stdenv.mkDerivation rec {
     bundle exec rake assets:precompile RAILS_ENV=production
   '';
 
-  # Log everything to STDOUT because otherwise the various rake-called
-  # modules attempt to create log directories in the ro filesystem.
-  postPatch = ''
-    substituteInPlace lib/gitlab/app_logger.rb --replace\
-        "'application.log'" "ENV[\"GITLAB_APPLICATION_LOG_PATH\"]"
-    mv config/gitlab.yml.example config/gitlab.yml
-    substituteInPlace config/gitlab.yml --replace "/home/git/gitlab-satellites/" "<%= ENV['GITLAB_SATELLITES_PATH'] %>"
-    substituteInPlace config/gitlab.yml --replace "/home/git/gitlab-shell/" "<%= ENV['GITLAB_SHELL_PATH'] %>"
-    substituteInPlace config/gitlab.yml --replace "/home/git/repositories/" "<%= ENV['GITLAB_REPOSITORIES_PATH'] %>"
-    substituteInPlace config/gitlab.yml --replace "/home/git/gitlab-shell/hooks/" "<%= ENV['GITLAB_SHELL_HOOKS_PATH'] %>"
-    substituteInPlace config/gitlab.yml --replace "example@example.com" "<%= ENV['GITLAB_EMAIL_FROM'] %>"
-    # NB careful with indendation when replacing: yml is whitespace-sensitive.
-    substituteInPlace config/gitlab.yml --replace "# user: git" "user: gitlab"
-    substituteInPlace config/gitlab.yml --replace "bin_path: /usr/bin/git" "bin_path: ${git}/bin/git"
-    substituteInPlace config/gitlab.yml --replace "host: localhost" "host: <%= ENV['GITLAB_HOST'] %>"
-    substituteInPlace config/gitlab.yml --replace "path: \"tmp/backups\"" "path: <%= ENV['GITLAB_BACKUP_PATH'] %>"
-  '';
-
   meta = with stdenv.lib; {
     homepage = http://www.gitlab.com/;
     platforms = platforms.linux;
diff --git a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
new file mode 100644
index 000000000000..f5532bbd67c9
--- /dev/null
+++ b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
@@ -0,0 +1,109 @@
+diff --git a/config/environments/production.rb b/config/environments/production.rb
+index 78bf543..9b37122 100644
+--- a/config/environments/production.rb
++++ b/config/environments/production.rb
+@@ -66,10 +66,10 @@ Gitlab::Application.configure do
+ 
+   config.action_mailer.delivery_method = :sendmail
+   # Defaults to:
+-  # # config.action_mailer.sendmail_settings = {
+-  # #   location: '/usr/sbin/sendmail',
+-  # #   arguments: '-i -t'
+-  # # }
++  config.action_mailer.sendmail_settings = {
++    location: '/var/setuid-wrappers/sendmail',
++    arguments: '-i -t'
++  }
+   config.action_mailer.perform_deliveries = true
+   config.action_mailer.raise_delivery_errors = true
+ 
+diff --git a/config/gitlab.yml.example b/config/gitlab.yml.example
+index e7a8d08..834ecaf 100644
+--- a/config/gitlab.yml.example
++++ b/config/gitlab.yml.example
+@@ -17,8 +17,8 @@ production: &base
+   ## GitLab settings
+   gitlab:
+     ## Web server settings (note: host is the FQDN, do not include http://)
+-    host: localhost
+-    port: 80 # Set to 443 if using HTTPS, see installation.md#using-https for additional HTTPS configuration details
++    host: <%= ENV['GITLAB_HOST'] || 'localhost' %>
++    port: <%= ENV['GITLAB_PORT'] || 80 %>
+     https: false # Set to true if using HTTPS, see installation.md#using-https for additional HTTPS configuration details
+ 
+     # Uncommment this line below if your ssh host is different from HTTP/HTTPS one
+@@ -31,11 +31,11 @@ production: &base
+     # relative_url_root: /gitlab
+ 
+     # Uncomment and customize if you can't use the default user to run GitLab (default: 'git')
+-    # user: git
++    user: gitlab
+ 
+     ## Email settings
+     # Email address used in the "From" field in mails sent by GitLab
+-    email_from: example@example.com
++    email_from: <%= ENV['GITLAB_EMAIL_FROM'] %>
+ 
+     # Email server smtp settings are in [a separate file](initializers/smtp_settings.rb.sample).
+ 
+@@ -230,12 +230,12 @@ production: &base
+   # GitLab Satellites
+   satellites:
+     # Relative paths are relative to Rails.root (default: tmp/repo_satellites/)
+-    path: /home/git/gitlab-satellites/
++    path: <%= ENV['GITLAB_SATELLITES_PATH'] %>
+     timeout: 30
+ 
+   ## Backup settings
+   backup:
+-    path: "tmp/backups"   # Relative paths are relative to Rails.root (default: tmp/backups/)
++    path: <%= ENV['GITLAB_BACKUP_PATH'] %>
+     # keep_time: 604800   # default: 0 (forever) (in seconds)
+     # upload:
+     #   # Fog storage connection settings, see http://fog.io/storage/ .
+@@ -249,11 +249,11 @@ production: &base
+ 
+   ## GitLab Shell settings
+   gitlab_shell:
+-    path: /home/git/gitlab-shell/
++    path: <%= ENV['GITLAB_SHELL_PATH'] %>
+ 
+     # REPOS_PATH MUST NOT BE A SYMLINK!!!
+-    repos_path: /home/git/repositories/
+-    hooks_path: /home/git/gitlab-shell/hooks/
++    repos_path: <%= ENV['GITLAB_REPOSITORIES_PATH'] %>
++    hooks_path: <%= ENV['GITLAB_SHELL_HOOKS_PATH'] %>
+ 
+     # Git over HTTP
+     upload_pack: true
+@@ -266,7 +266,7 @@ production: &base
+   # CAUTION!
+   # Use the default values unless you really know what you are doing
+   git:
+-    bin_path: /usr/bin/git
++    bin_path: git
+     # The next value is the maximum memory size grit can use
+     # Given in number of bytes per git object (e.g. a commit)
+     # This value can be increased if you have very large commits
+@@ -299,7 +299,7 @@ test:
+   gravatar:
+     enabled: true
+   gitlab:
+-    host: localhost
++    host: <%= ENV['GITLAB_HOST'] %>
+     port: 80
+ 
+     # When you run tests we clone and setup gitlab-shell
+diff --git a/lib/gitlab/app_logger.rb b/lib/gitlab/app_logger.rb
+index 8e4717b..abfe2e4 100644
+--- a/lib/gitlab/app_logger.rb
++++ b/lib/gitlab/app_logger.rb
+@@ -1,7 +1,7 @@
+ module Gitlab
+   class AppLogger < Gitlab::Logger
+     def self.file_name
+-      'application.log'
++      ENV["GITLAB_APPLICATION_LOG_PATH"]
+     end
+ 
+     def format_message(severity, timestamp, progname, msg)
