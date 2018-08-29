From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Wed, 29 Aug 2018 15:13:02 +0000
Message-ID: <45644.rc213719183@nixpkgs.nixlore.dev>
In-Reply-To: <45644.patch.c44504410ba5@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.patch.c44504410ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r213719183
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ pysha3 pycrypto ];
> +
> +  # setuptools-markdown uses pypandoc which is broken at the moment
> +  preConfigure = ''
> +    substituteInPlace setup.py --replace \'setuptools-markdown\' ""
> +  '';
> +
> +  disabled = !(pythonAtLeast "3.5");

`pythonOlder`
