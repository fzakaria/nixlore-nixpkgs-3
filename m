From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Thu, 09 Aug 2018 15:00:56 +0000
Message-ID: <44657.rc208964330@nixpkgs.nixlore.dev>
In-Reply-To: <44657.rc208723887@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.rc208723887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r208964330
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ] ++ lib.optional (pythonOlder "3.2") futures
> +    ++ lib.optional (pythonOlder "3.4") singledispatch;
> +
> +  # tests take about 10-15 minutes
> +  # ignore 5 cli tests out of 1000 total tests that fail due to subprocesses
> +  # these tests are not critical to the library (only the cli)
> +  checkPhase = ''
> +    py.test distributed -m "not avoid-travis" -r s --timeout-method=thread --timeout=300 --durations=20 --ignore="distributed/cli/tests"

From https://bitbucket.org/pytest-dev/pytest-timeout/:

> Setting a timeout to 0 seconds disables the timeout, so if you have a global timeout set you can still disable the timeout by using the mark.

However, I'd prefer to just get rid of `pytest-timeout` if that's possible. Otherwise, just set `--timeout=0`.
