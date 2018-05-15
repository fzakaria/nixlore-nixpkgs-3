From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/statsd: refactor test
Date: Tue, 15 May 2018 20:15:18 +0000
Message-ID: <40554.rc188421728@nixpkgs.nixlore.dev>
In-Reply-To: <40554.rc188416484@nixpkgs.nixlore.dev>
References: <40554@nixpkgs.nixlore.dev> <40554.rc188416484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40554#discussion_r188421728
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
> +    $machine->succeed('[ "health: up" = "$(echo health | nc 127.0.0.1 8126 -w 1)" ];');

Also, I think this would be simpler, easier to read and more consistent with the rest:
```
$machine->succeed("echo health | nc -w 120 127.0.0.1 8126 -w 120 | grep -q 'health: up' ");
```
