From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Wed, 09 Oct 2019 23:32:48 +0000
Message-ID: <70840.rc333276336@nixpkgs.nixlore.dev>
In-Reply-To: <70840.rc333272475@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.rc333272475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r333276336
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +# , lz4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aioinflux";
> +  version = "0.9.0";
> +
> +  disabled = !(pythonAtLeast "3.6");

Looks like I chose the wrong package to copy from, `pythonOlder` is much clearer. 

Is this an actual commit suggestion, or are you just being helpful? Accepting your commit suggestion will spoil my perfect commit messages.

There's a couple other packages that didn't get the memo:
```sh
$ rg 'disabled = !\(?pythonAtLeast'  -l
aioprocessing/default.nix
jupyter-repo2docker/default.nix
moviepy/default.nix
nest-asyncio/default.nix
aioinflux/default.nix
```
Maybe we could have a separate commit that cleans them up?
