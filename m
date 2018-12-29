From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab-runner: Allow reload instead of restart on configuration change
Date: Sat, 29 Dec 2018 22:54:02 +0000
Message-ID: <53048.rc244516926@nixpkgs.nixlore.dev>
In-Reply-To: <53048.patch.510631bafd30@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev> <53048.patch.510631bafd30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048#discussion_r244516926
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -116,10 +116,14 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
> +      preStart = "cp ${configFile} /var/lib/gitlab-runner/config.toml";
> +      reload = "cp ${configFile} /var/lib/gitlab-runner/config.toml";
> +      reloadIfChanged = true;
>        serviceConfig = {
> +        StateDirectory = "gitlab-runner";
>          ExecStart = ''${cfg.package.bin}/bin/gitlab-runner run \
>            --working-directory ${cfg.workDir} \

what's done inside working-directory? does it make sense to point this to `StateDirectory` in default case? What about `RuntimeDirectory`?
Do we want to allow it to be configurable at all?
