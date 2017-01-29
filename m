From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Proposal/fetchpypi generalized fetching from pypi
Date: Sun, 29 Jan 2017 17:35:58 +0000
Message-ID: <22257.rc98358219@nixpkgs.nixlore.dev>
In-Reply-To: <22257.patch.df6185bf7aa8@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev> <22257.patch.df6185bf7aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257#discussion_r98358219
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -37,6 +37,20 @@ let
> [...]
> +      _pdrv = builtins.parseDrvName _name;
> +    in
> +      pkgs.fetchurl {
> +        inherit sha256;
> +        url = "mirror://pypiio/${kind}/${builtins.substring 0 1 _name}/${_pdrv.name}/${_name}${ext}";
> +   });
> +
> +  fetchSource = args: fetchPypiMirror (args // { kind = "source"; ext=".tar.gz"; });

I used a `types` attributeset with a bunch of common extensions, that might be a bit more extensible
