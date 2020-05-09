From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 08:38:46 +0000
Message-ID: <85463.rc422470199@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc422463843@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc422463843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422470199
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/bytestructures/default.nix b/pkgs/development/guile-modules/bytestructures/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "TaylanUB";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0q0habjiy3h9cigb7q1br9kz6z212dn2ab31f6dgd3rrmsfn5rvb";
> +  };
> +
> +  postConfigure = ''
> +    sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;

> These paths have to be linked at by guile

Are you talking about the wrapping done at `guix/default.nix` that adds `GUILE_LOAD_COMPILED_PATH` to the environment?

It just seems weird to me, that a package maintained by Guix's developers (at least in a certain sense) - a package that's needed to bootstrap a package manager which is based on Nix, will need such hacky workarounds to fix paths in `$out`. Guix doesn't put these to any of those guile dependencies, see:

- https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/guile.scm?id=5d9e2187929ed7e8d46ec3cb3174fd78c1846360#n490
- https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/guile.scm?id=5d9e2187929ed7e8d46ec3cb3174fd78c1846360#n654

Moreover, they have Guile 3.0.
