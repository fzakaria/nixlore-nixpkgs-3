From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum: add support for LedgerHQ hardware wallet
Date: Thu, 12 Oct 2017 18:12:05 +0000
Message-ID: <30347.rc144368243@nixpkgs.nixlore.dev>
In-Reply-To: <30347.rc144360305@nixpkgs.nixlore.dev>
References: <30347@nixpkgs.nixlore.dev> <30347.rc144360305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30347#discussion_r144368243
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btchip/default.nix b/pkgs/development/python-modules/btchip/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16g9l3rpxpvvkdx08mgy0ligvsfcpzdrh4hplj104cpprrbsqd6v";
> +  };
> +
> +  buildInputs = [ hidapi pyscard ecdsa ];

@FRidh there are definitely references to these three libraries in the `btchip` code.
