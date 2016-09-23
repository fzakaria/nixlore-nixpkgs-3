From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Fri, 23 Sep 2016 20:24:46 +0000
Message-ID: <18694.rc80320336@nixpkgs.nixlore.dev>
In-Reply-To: <18694.rc79936734@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.rc79936734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r80320336
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -0,0 +1,51 @@
> [...]
> +      group = "gitlab-runner";
> +      extraGroups = [ "docker" ];
> +      uid = config.ids.uids.gitlab-runner;
> +      home = cfg.workDir;
> +      createHome = true;
> +    };
> +
> +    users.extraGroups.gitlab-runner.gid = config.ids.gids.gitlab-runner;

I checked and the user is not the user the gitlab-runner runs as but it is the user that the builds/scripts the runner executes are run as. What do you suggest?
