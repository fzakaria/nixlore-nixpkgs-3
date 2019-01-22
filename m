From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 13:43:03 +0000
Message-ID: <54425.rc249782988@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249664754@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249664754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249782988
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  checkInputs = [
> +    flake8
> +    pytest
> +    pytestcov
> +  ];
> +
> +  # Exclude test in root directory from 5 years ago, test_load_asc_bench.py
> +  # Has progressbar dependency that doesn't look like even supports Python 3.x

It looks like it is just an outdated test, polyfilled `progressbar` with `progressbar33` and I get an error of `ImportError: cannot import name 'Exportable' from 'pgpy.types' (/build/source/pgpy/types.py)` and checking `pgpy/types.py` there doesn't seem to any object called `Exportable` there.

Though `progressbar2` seems to be blocked by a single test with no blunt error I can make out, https://hydra.nixos.org/build/87231550/nixlog/1.
