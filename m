From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab-runner: Allow reload instead of restart on configuration change
Date: Mon, 15 Apr 2019 11:40:14 +0000
Message-ID: <53048.rc275319543@nixpkgs.nixlore.dev>
In-Reply-To: <53048.rc275296419@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev> <53048.rc275296419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048#discussion_r275319543
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -116,10 +116,14 @@ in
>          ++ optional hasDocker "docker.service";
>        requires = optional hasDocker "docker.service";
>        wantedBy = [ "multi-user.target" ];
> +      preStart = "cp ${configFile} /var/lib/gitlab-runner/config.toml";
> +      reload = "cp ${configFile} /var/lib/gitlab-runner/config.toml";

If i remember correctly then this file will be updated with the token of the gitlab ci master
