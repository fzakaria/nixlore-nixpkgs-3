From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.8.2 -> 1.8.3
Date: Wed, 19 Jun 2019 00:59:23 +0000
Message-ID: <63413.c503365058@nixpkgs.nixlore.dev>
In-Reply-To: <63413@nixpkgs.nixlore.dev>
References: <63413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63413#issuecomment-503365058
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu this fixes it:
```
~/nixpkgs> git diff
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 7daa2dd0d4c..d1807a90619 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -307,6 +307,7 @@ in
     systemd.tmpfiles.rules = [
       "d '${cfg.stateDir}' - ${cfg.user} gitea - -"
       "d '${cfg.stateDir}/conf' - ${cfg.user} gitea - -"
+      "d '${cfg.stateDir}/custom' - ${cfg.user} gitea - -"
       "d '${cfg.stateDir}/custom/conf' - ${cfg.user} gitea - -"
       "d '${cfg.repositoryRoot}' - ${cfg.user} gitea - -"
       "Z '${cfg.stateDir}' - ${cfg.user} gitea - -"
```
If I had to take a wild guess... the systemd-tmpfiles application has changed ever so slightly between the version of systemd in 19.03 and master and this is causing the difference?

@flokli or @andir might know off the top of their head... but I'm not going to dig through changelogs at this point.
