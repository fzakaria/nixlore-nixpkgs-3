From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 23 May 2020 14:03:48 +0000
Message-ID: <85862.rc429548871@nixpkgs.nixlore.dev>
In-Reply-To: <85862.patch.7b368b30727d@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.patch.7b368b30727d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r429548871
X-GitHub-Login: andir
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

Why do we have to create the directories in the test?
I just moved system to the latest nixos-unstable bump and the log directory wasn't created automatically. I think we shouldn't fixup the tests like this. It is hiding the real errors...
