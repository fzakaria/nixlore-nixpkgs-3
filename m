From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Wed, 29 Aug 2018 15:13:21 +0000
Message-ID: <45644.rc213719292@nixpkgs.nixlore.dev>
In-Reply-To: <45644.patch.541a13ca0ae4@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.patch.541a13ca0ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r213719292
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-typing/default.nix b/pkgs/development/python-modules/eth-typing/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  # setuptools-markdown uses pypandoc which is broken at the moment
> +  preConfigure = ''
> +    substituteInPlace setup.py --replace \'setuptools-markdown\' ""
> +  '';
> +
> +  disabled = !(pythonAtLeast "3.5");

`pythonOlder`
