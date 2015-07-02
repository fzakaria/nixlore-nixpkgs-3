From: "Rongsong Shen" <rongsong.shen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fix error of gitlab to open background jobs and Logs page
Date: Thu, 02 Jul 2015 09:23:15 +0000
Message-ID: <8599.patch.1a3a659e8794@nixpkgs.nixlore.dev>
In-Reply-To: <8599@nixpkgs.nixlore.dev>
References: <8599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8599/commits/1a3a659e8794f93ea9f25d55ed00b7802d75cd33
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix        | 10 ++++--
 .../gitlab/remove-hardcoded-locations.patch   | 35 ++++++++++++++-----
 .../interpreters/ruby/bundler-head.nix        |  3 +-
 3 files changed, 35 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 4505c5ceb84f..bdf5888e1ec4 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -50,7 +50,7 @@ let
           --set GEM_HOME '${gemHome}'\
           --set UNICORN_PATH "${cfg.stateDir}/"\
           --set GITLAB_PATH "${pkgs.gitlab}/share/gitlab/"\
-          --set GITLAB_APPLICATION_LOG_PATH "${cfg.stateDir}/log/application.log"\
+          --set GITLAB_APPLICATION_LOG_PATH "${cfg.stateDir}/log/"\
           --set GITLAB_SATELLITES_PATH "${cfg.stateDir}/satellites"\
           --set GITLAB_SHELL_PATH "${pkgs.gitlab-shell}"\
           --set GITLAB_REPOSITORIES_PATH "${cfg.stateDir}/repositories"\
@@ -178,7 +178,7 @@ in {
       environment.GEM_HOME = gemHome;
       environment.UNICORN_PATH = "${cfg.stateDir}/";
       environment.GITLAB_PATH = "${pkgs.gitlab}/share/gitlab/";
-      environment.GITLAB_APPLICATION_LOG_PATH = "${cfg.stateDir}/log/application.log";
+      environment.GITLAB_APPLICATION_LOG_PATH = "${cfg.stateDir}/log/";
       environment.GITLAB_SATELLITES_PATH = "${cfg.stateDir}/satellites";
       environment.GITLAB_SHELL_PATH = "${pkgs.gitlab-shell}";
       environment.GITLAB_REPOSITORIES_PATH = "${cfg.stateDir}/repositories";
@@ -198,6 +198,8 @@ in {
         ruby
         openssh
         nodejs
+	procps
+	coreutils
       ];
       serviceConfig = {
         Type = "simple";
@@ -216,7 +218,7 @@ in {
       environment.GEM_HOME = gemHome;
       environment.UNICORN_PATH = "${cfg.stateDir}/";
       environment.GITLAB_PATH = "${pkgs.gitlab}/share/gitlab/";
-      environment.GITLAB_APPLICATION_LOG_PATH = "${cfg.stateDir}/log/application.log";
+      environment.GITLAB_APPLICATION_LOG_PATH = "${cfg.stateDir}/log/";
       environment.GITLAB_SATELLITES_PATH = "${cfg.stateDir}/satellites";
       environment.GITLAB_SHELL_PATH = "${pkgs.gitlab-shell}";
       environment.GITLAB_REPOSITORIES_PATH = "${cfg.stateDir}/repositories";
@@ -234,6 +236,8 @@ in {
         ruby
         openssh
         nodejs
+        procps
+        coreutils
       ];
       preStart = ''
         # TODO: use env vars
diff --git a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
index f5532bbd67c9..e1c17ab2deb9 100644
--- a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
+++ b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
@@ -96,14 +96,31 @@ index e7a8d08..834ecaf 100644
      # When you run tests we clone and setup gitlab-shell
 diff --git a/lib/gitlab/app_logger.rb b/lib/gitlab/app_logger.rb
 index 8e4717b..abfe2e4 100644
---- a/lib/gitlab/app_logger.rb
-+++ b/lib/gitlab/app_logger.rb
-@@ -1,7 +1,7 @@
- module Gitlab
-   class AppLogger < Gitlab::Logger
-     def self.file_name
--      'application.log'
-+      ENV["GITLAB_APPLICATION_LOG_PATH"]
+--- a/lib/gitlab/logger.rb
++++ b/lib/gitlab/logger.rb
+@@ -8,21 +8,22 @@
+       build.info(message)
      end
  
-     def format_message(severity, timestamp, progname, msg)
+     def self.read_latest
+-      path = Rails.root.join("log", file_name)
++      path = File.join(ENV['GITLAB_APPLICATION_LOG_PATH'], file_name)
+       self.build unless File.exist?(path)
+       tail_output, _ = Gitlab::Popen.popen(%W(tail -n 2000 #{path}))
+       tail_output.split("\n")
+     end
+ 
+     def self.read_latest_for(filename)
+-      path = Rails.root.join("log", filename)
++      path = File.join(ENV['GITLAB_APPLICATION_LOG_PATH'], filename)
+       tail_output, _ = Gitlab::Popen.popen(%W(tail -n 2000 #{path}))
+       tail_output.split("\n")
+     end
+ 
+     def self.build
+-      new(Rails.root.join("log", file_name))
++      path = File.join(ENV['GITLAB_APPLICATION_LOG_PATH'], file_name)
++      new(path)
+     end
+   end
+ end
diff --git a/pkgs/development/interpreters/ruby/bundler-head.nix b/pkgs/development/interpreters/ruby/bundler-head.nix
index 6edc01041f23..2c312e52f478 100644
--- a/pkgs/development/interpreters/ruby/bundler-head.nix
+++ b/pkgs/development/interpreters/ruby/bundler-head.nix
@@ -5,7 +5,8 @@ buildRubyGem {
   src = fetchgit {
     url = "https://github.com/bundler/bundler.git";
     rev = "a2343c9eabf5403d8ffcbca4dea33d18a60fc157";
-    sha256 = "11pbg71bhp66nyhwk0cpbcn1fhp4amv8sr2vx8dw83dcnqqafn92";
+#    sha256 = "11pbg71bhp66nyhwk0cpbcn1fhp4amv8sr2vx8dw83dcnqqafn92";
+    sha256 = "1vzm21fc37w89psxfk2fzi64zyb3gyhzr9smd6jk2r2kvgp6d38b";
     leaveDotGit = true;
   };
   dontPatchShebangs = true;
