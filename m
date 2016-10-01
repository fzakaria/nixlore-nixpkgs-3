From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Sat, 01 Oct 2016 14:16:33 +0000
Message-ID: <15785.rc81450832@nixpkgs.nixlore.dev>
In-Reply-To: <15785.rc81450076@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev> <15785.rc81450076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#discussion_r81450832
X-GitHub-Login: matthiasbeyer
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

Nope, I'm not. I would need to change it to `propagatedBuildInputs`, am I right?
