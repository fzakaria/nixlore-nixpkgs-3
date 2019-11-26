From: "roconnor-blockstream" <roconnor-blockstream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 0.18.1 -> 0.19.0.1
Date: Tue, 26 Nov 2019 00:39:59 +0000
Message-ID: <74128.rc350493475@nixpkgs.nixlore.dev>
In-Reply-To: <74128.patch.35e70e8a09ac@nixpkgs.nixlore.dev>
References: <74128@nixpkgs.nixlore.dev> <74128.patch.35e70e8a09ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74128#discussion_r350493475
X-GitHub-Login: roconnor-blockstream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0.19.0.1";
>  
>    src = fetchurl {
>      urls = [ "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>               "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>             ];
> -    sha256 = "5c7d93f15579e37aa2d1dc79e8f5ac675f59045fceddf604ae0f1550eb03bf96";
> +    sha256 = "1172dl4b8h2a80ilk9sfgbl8yi55k6hs4b1m07nic2ls4irgkjbs";

We need to change this to use the hex form of the SHA256 values: `7ac9f972249a0a16ed01352ca2a199a5448fe87a4ea74923404a40b4086de284` which makes it easier to match against the `SHA256SUMS.asc` file.
