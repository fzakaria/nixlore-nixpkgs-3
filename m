From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab-runner: Allow reload instead of restart on configuration change
Date: Mon, 15 Apr 2019 10:23:13 +0000
Message-ID: <53048.rc275296419@nixpkgs.nixlore.dev>
In-Reply-To: <53048.patch.510631bafd30@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev> <53048.patch.510631bafd30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048#discussion_r275296419
X-GitHub-Login: bachp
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

Wouldn't this also work with changing a symlink? Having a copy makes it harder to see where the settings come from.
