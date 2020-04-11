From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Sat, 11 Apr 2020 20:12:28 +0000
Message-ID: <84139.rc407105901@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc407104580@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc407104580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r407105901
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -1,160 +1,452 @@
> [...]
>        requires = optional hasDocker "docker.service";
>        wantedBy = [ "multi-user.target" ];
> +      environment = config.networking.proxy.envVars // {
> +        HOME = "/var/lib/gitlab-runner";
> +      };
> +      path = with pkgs; [
> +        bash
> +        docker-machine

It's not needed for `docker` executor, removed.
