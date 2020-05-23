From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 23 May 2020 14:18:08 +0000
Message-ID: <85862.rc429549976@nixpkgs.nixlore.dev>
In-Reply-To: <85862.rc429548871@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.rc429548871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r429549976
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/service-runner.nix b/nixos/tests/service-runner.nix
> @@ -23,7 +23,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>          machine.fail(f"curl {url}")
>          machine.succeed(
>              """
> -            mkdir -p /run/nginx /var/spool/nginx/logs
> +            mkdir -p /run/nginx /var/log/nginx /var/cache/nginx

Service nginx disabled by default:
```
systemd.services.nginx.enable = false;
```
Folders `/run/nginx`, `/var/log/nginx` and `/var/cache/nginx` not created automatically.
