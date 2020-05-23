From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 23 May 2020 15:45:04 +0000
Message-ID: <85862.rc429556655@nixpkgs.nixlore.dev>
In-Reply-To: <85862.rc429548871@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.rc429548871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r429556655
X-GitHub-Login: roberth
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

So the confusion here is that this is not a test for nginx but a test for the `service-runner` script.

`service-runner` is a mostly convenience for testing, but you could use it experimentally for other purposes. I don't use it for anything critical. I wrote this test to avoid bitrot in `service-runner`. I picked nginx because it stresses the argument handling in `service-runner`.

As flokli said, this changed line is a perfectly acceptable solution.
