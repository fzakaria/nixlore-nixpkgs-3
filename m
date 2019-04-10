From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> unstable-2019-04-08
Date: Wed, 10 Apr 2019 13:41:11 +0000
Message-ID: <59258.rc273964743@nixpkgs.nixlore.dev>
In-Reply-To: <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
References: <59258@nixpkgs.nixlore.dev> <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59258#discussion_r273964743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -1,65 +1,60 @@
> [...]
>    ];
>  
> -  checkInputs = with pythonPackages; [ hypothesis twisted ];
> +  # Tests are usually run via tox, but we don't need this overhead.
> +  # Still a lot of tests are failing, need some help to debug this.
> +  # checkPhase = ''
> +  #   trial --rterrors allmydata
> +  # '';

Please keep the `checkPhase` and set `doCheck = false`.
We might be able to help if you post the output of a test run.
