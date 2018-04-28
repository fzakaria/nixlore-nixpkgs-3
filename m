From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 20:13:38 +0000
Message-ID: <39660.rc184863983@nixpkgs.nixlore.dev>
In-Reply-To: <39660.patch.6237aef017e2@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev> <39660.patch.6237aef017e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#discussion_r184863983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    sha256 = "0hpzhkpv7sbwkcva7x914yvzcf1d1a952ynbcx6mvlgv5lqghc39";
> +  };
> +
> +  # No need for coverage stats in Nix builds
> +  postPatch = ''
> +    substituteInPlace setup.py --replace \
> +      "test_reqs = ['pytest', 'pytest-cov']" \
> +      "test_reqs = ['pytest']"

It will require even less maintenance if using
```
substituteInPlace setup.py --replace ", 'pytest-cov'" ""
```
