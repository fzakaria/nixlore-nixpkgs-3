From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Mon, 12 Feb 2018 08:09:53 +0000
Message-ID: <34872.rc167484941@nixpkgs.nixlore.dev>
In-Reply-To: <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev> <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#discussion_r167484941
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/conda/default.nix b/pkgs/development/interpreters/conda/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +# $ conda-install
> +#
> +# Under normal usage, simply call `conda-shell` to activate the FHS env,
> +# and then use conda commands as normal:
> +# $ conda-shell
> +# $ conda install spyder
> +let
> +  minicondaInstaller = pkgs.stdenv.mkDerivation rec {

I think it makes more sense to use `runCommand` here
