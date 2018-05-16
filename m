From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/statsd: refactor test
Date: Wed, 16 May 2018 07:39:07 +0000
Message-ID: <40554.rc188528722@nixpkgs.nixlore.dev>
In-Reply-To: <40554.patch.1f82a707abc7@nixpkgs.nixlore.dev>
References: <40554@nixpkgs.nixlore.dev> <40554.patch.1f82a707abc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40554#discussion_r188528722
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/statsd.nix b/nixos/tests/statsd.nix
> @@ -33,8 +33,19 @@ with lib;
> [...]
> -    $statsd1->waitForUnit("statsd.service");
> -    $statsd1->waitUntilSucceeds("nc -z 127.0.0.1 8126");
> +    $machine->start();
> +    $machine->waitForUnit("statsd.service");
> +    $machine->waitForOpenPort(8126);
> +
> +    # check state of the `statsd` server
> +    $machine->succeed('[ "health: up" = "$(echo health | nc 127.0.0.1 8126 -w 120)" ];');

You need to add `-N` for all TCP connections (but _not_ for UDP) so the connection is closed after EOF on input. Otherwise this will wait 120s even after a successful connection, and the test takes forever.
