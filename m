From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Thu, 09 Aug 2018 15:46:20 +0000
Message-ID: <42619.rc208981636@nixpkgs.nixlore.dev>
In-Reply-To: <42619.patch.3ffca639a420@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.patch.3ffca639a420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r208981636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "base58";
> +    rev = "871dbe14fe8e9675ef262a5e06fbf3874562a28c";
> +    sha256 = "0f8isdpvbgw0sqn9bj7hk47y8akpvdl8sn6rkszla0xb92ywj0f6";
> +  };
> +
> +  buildInputs = [ pytest pytestpep8 pytestflakes pytestcov pyhamcrest ];
> +  checkPhase = ''
> +    pytest --pep8 --flakes --cov=base58

It would be better to remove the flags from this line and appropriate packages from `checkInputs`. They are not interesting for Nixpkgs.
