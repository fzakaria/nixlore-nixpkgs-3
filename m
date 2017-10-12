From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum: add support for LedgerHQ hardware wallet
Date: Thu, 12 Oct 2017 12:27:41 +0000
Message-ID: <30347.rc144273387@nixpkgs.nixlore.dev>
In-Reply-To: <30347.patch.e06861b5d5be@nixpkgs.nixlore.dev>
References: <30347@nixpkgs.nixlore.dev> <30347.patch.e06861b5d5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30347#discussion_r144273387
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btchip/default.nix b/pkgs/development/python-modules/btchip/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  buildInputs = [ hidapi pyscard ecdsa ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python communication library for Ledger Hardware Wallet products";
> +    homepage = "https://github.com/LedgerHQ/btchip-python";
> +    license = licenses.apache2;

Use `licenses.asl20`. You can test meta eval by `nix-instantiate --eval --strict -A foo.meta`.
