From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 08:39:19 +0000
Message-ID: <44657.rc208500631@nixpkgs.nixlore.dev>
In-Reply-To: <44657.rc208500520@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.rc208500520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r208500631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  checkPhase = ''
> +    py.test distributed
> +  '';
> +
> +  # py.test not picking up local config file, even when running
> +  # manually: E ValueError: no option named '--runslow'
> +  doCheck = false;

See https://github.com/dask/distributed/blob/master/continuous_integration/travis/install.sh#L57
