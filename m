From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Wed, 19 Oct 2016 08:08:52 +0000
Message-ID: <15785.rc84016286@nixpkgs.nixlore.dev>
In-Reply-To: <15785.rc81450076@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev> <15785.rc81450076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#discussion_r84016286
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1870,6 +1870,24 @@ in modules // {
> [...]
> +    name = "beancount-pygments-lexer-${version}";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/b/beancount-pygments-lexer/${name}.tar.gz";
> +      sha256 = "0qil39ckf6jhlgjwlxjrfphmx5zs9zhp0b92mrw99kbi06f1qcdq";
> +    };
> +
> +    buildInputs = with self; [ pygments ];

if it is a runtime dependency, then yes.
