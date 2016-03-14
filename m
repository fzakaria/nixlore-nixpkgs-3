From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab service startup fix
Date: Mon, 14 Mar 2016 03:05:01 +0000
Message-ID: <13906.patch.10198b586e4c@nixpkgs.nixlore.dev>
In-Reply-To: <13906@nixpkgs.nixlore.dev>
References: <13906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13906/commits/10198b586e4c7a177b7922c511c0176051f730c4
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-gitlab-sidekiq was being started with a misspelled argument name
 which caused the mailer queue to never run and never send mail
---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index cc50bfbea531..85b3ab6f9249 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -328,7 +328,7 @@ in {
         Group = cfg.group;
         TimeoutSec = "300";
         WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
-        ExecStart="${bundler}/bin/bundle exec \"sidekiq -q post_receive -q mailer -q system_hook -q project_web_hook -q gitlab_shell -q common -q default -e production -P ${cfg.statePath}/tmp/sidekiq.pid\"";
+        ExecStart="${bundler}/bin/bundle exec \"sidekiq -q post_receive -q mailers -q system_hook -q project_web_hook -q gitlab_shell -q common -q default -e production -P ${cfg.statePath}/tmp/sidekiq.pid\"";
       };
     };
 
