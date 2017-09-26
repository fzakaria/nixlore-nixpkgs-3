From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-eval-faliures: Print Dependency failures as well as direct failures and update to Python3
Date: Tue, 26 Sep 2017 22:17:30 +0000
Message-ID: <29760.rc141200050@nixpkgs.nixlore.dev>
In-Reply-To: <29760.rc140979627@nixpkgs.nixlore.dev>
References: <29760@nixpkgs.nixlore.dev> <29760.rc140979627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29760#discussion_r141200050
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/hydra-eval-failures.py b/maintainers/scripts/hydra-eval-failures.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p pythonFull pythonPackages.requests pythonPackages.pyquery pythonPackages.click
> +#!nix-shell -i python3 -p python3Full python3Packages.requests python3Packages.pyquery python3Packages.click

???

The closest I've been able to get to what you suggest is

    nix-shell -E 'with import <nixpkgs> {}; [(python3.withPackages(ps: with ps; [ requests pyquery click ])) python3Full]'

but that fails with "a single derivation is required"

it seems that it should be possible to do

    nix-shell -p 'python35.withPackages(ps: with ps; [ numpy toolz ])'

but [the documentation](https://github.com/NixOS/nixpkgs/blame/9d9a28f/doc/languages-frameworks/python.md#L115) is wrong, since I get this error:

    undefined variable ‘python35’ at (string):1:1

(same with python36)
