From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum: add support for LedgerHQ hardware wallet
Date: Thu, 12 Oct 2017 18:59:04 +0000
Message-ID: <30347.rc144380776@nixpkgs.nixlore.dev>
In-Reply-To: <30347.rc144360305@nixpkgs.nixlore.dev>
References: <30347@nixpkgs.nixlore.dev> <30347.rc144360305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30347#discussion_r144380776
X-GitHub-Login: FRidh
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

in order for Python modules to find each other, they need to be added as `propagatedBuildInputs`.
