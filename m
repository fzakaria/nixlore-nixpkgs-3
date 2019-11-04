From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Mon, 04 Nov 2019 18:24:11 +0000
Message-ID: <71684.rc342199125@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc340032975@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc340032975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r342199125
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,685 @@
> [...]
> +                continue
> +            log.log('killing {} (pid {})'.format(machine.name, machine.pid))
> +            machine.process.kill()
> +
> +    log.close()
> +
> +
> +tic = time.time()

I second that, being able to use this file as a library has many benefits (including easier understanding when reading the code).

Also gets rid of global state for when [strict python](https://instagram-engineering.com/python-at-scale-strict-modules-c0bb9245c834) becomes a thing :)
