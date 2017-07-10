From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner service: add graceful termination
Date: Mon, 10 Jul 2017 07:44:24 +0000
Message-ID: <27222.rc126352847@nixpkgs.nixlore.dev>
In-Reply-To: <27222.rc126290159@nixpkgs.nixlore.dev>
References: <27222@nixpkgs.nixlore.dev> <27222.rc126290159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27222#discussion_r126352847
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -15,6 +15,23 @@ in
> [...]
>  
> +    graceful = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        Finish all remaining jobs before stopping, restarting or reconfiguring.
> +        If not set gitlab-runner will stop immediatly without waiting for jobs to finish,
> +        which will lead to faild builds.

Also misses a comma after set.
