From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: added test
Date: Mon, 06 Mar 2017 14:04:34 +0000
Message-ID: <23105.rc104419782@nixpkgs.nixlore.dev>
In-Reply-To: <23105.rc104416666@nixpkgs.nixlore.dev>
References: <23105@nixpkgs.nixlore.dev> <23105.rc104416666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23105#discussion_r104419782
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/riak-cs.nix b/nixos/tests/riak-cs.nix
> @@ -0,0 +1,78 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    startAll;
> +
> +    $master->waitForUnit("riak");
> +    $master->sleep(20); # Hopefully this is long enough!!

That was a relic from the riak.nix test. Riak takes a non-deterministic time to boot (configuration depends on how long the boot sequence should be), so (I'm assuming) the original author added the comment that 20 seconds should be long enough for vanilla Riak to boot.
