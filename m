From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/statsd: refactor test
Date: Wed, 16 May 2018 07:41:29 +0000
Message-ID: <40554.rc188529244@nixpkgs.nixlore.dev>
In-Reply-To: <40554.patch.1f82a707abc7@nixpkgs.nixlore.dev>
References: <40554@nixpkgs.nixlore.dev> <40554.patch.1f82a707abc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40554#discussion_r188529244
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/statsd.nix b/nixos/tests/statsd.nix
> @@ -33,8 +33,19 @@ with lib;
> [...]
> +    # check state of the `statsd` server
> +    $machine->succeed('[ "health: up" = "$(echo health | nc 127.0.0.1 8126 -w 120)" ];');
> +
> +    # confirm basic examples for metrics derived from docs:
> +    # https://github.com/etsy/statsd/blob/v0.8.0/README.md#usage and
> +    # https://github.com/etsy/statsd/blob/v0.8.0/docs/admin_interface.md
> +    $machine->succeed("echo 'foo:1|c' | nc -u -w 120  127.0.0.1 8125");
> +    $machine->succeed("echo counters | nc -w 120 127.0.0.1 8126 | grep foo");

This (and everything below) is TCP again. Add `-N`.
