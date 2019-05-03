From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.17.3 -> 0.18.0, enable and run unit tests
Date: Fri, 03 May 2019 16:46:34 +0000
Message-ID: <60848.rc280848361@nixpkgs.nixlore.dev>
In-Reply-To: <60848.patch.fcf83a23aaab@nixpkgs.nixlore.dev>
References: <60848@nixpkgs.nixlore.dev> <60848.patch.fcf83a23aaab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60848#discussion_r280848361
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
> @@ -1,17 +1,17 @@
> [...]
>      urls = [ "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>               "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>             ];
> -    sha256 = "0am4pnaf2cisv172jqx6jdpzx770agm8777163lkjbw3ryslymiy";
> +    sha256 = "5e4e6890e07b620a93fdb24605dae2bb53e8435b2a93d37558e1db1913df405f";
>    };
>  
>    nativeBuildInputs = [ pkgconfig autoreconfHook ]

Could you do me a favour and move `python3` from `nativeBuildInputs` to `checkInputs`?  We can also do it in a new PR if you think that is better.
