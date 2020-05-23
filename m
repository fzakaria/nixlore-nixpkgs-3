From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 23 May 2020 14:21:27 +0000
Message-ID: <85862.rc429550209@nixpkgs.nixlore.dev>
In-Reply-To: <85862.rc429548871@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.rc429548871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r429550209
X-GitHub-Login: flokli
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

That `service-runner` module seems to be a "startup script generator", by parsing unit attributes.

It was [added in 2013](https://github.com/nixos/nixpkgs/commit/2b0aea17934fda4aca24d4b6b99f0b9c24486ff7#diff-150236180cfb973955f1372554008dd5), and hasn't really seen a lot of changes to get on par with systemd.

I'm not sure who is using the service-runner thing today (@roberth maybe?), but I expect to not really work with many of the modules we use, and the systemd features we make use of.

Creating the directories was mostly added as a hack to not break the test, and I'd say adding support for all of systemd's features into a startup script generator was out of scope for this PR.
