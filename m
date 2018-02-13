From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Tue, 13 Feb 2018 04:06:53 +0000
Message-ID: <34872.rc167756459@nixpkgs.nixlore.dev>
In-Reply-To: <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev> <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#discussion_r167756459
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/conda/default.nix b/pkgs/development/interpreters/conda/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +# $ conda-shell
> +# $ conda install spyder
> +let
> +  version = "4.3.31";
> +  src = fetchurl {
> +      url = "https://repo.continuum.io/miniconda/Miniconda3-${version}-Linux-x86_64.sh";
> +      sha256 = "1rklq81s9v7xz1q0ha99w2sl6kyc5vhk6b21cza0jr3b8cgz0lam";
> +  };

Thanks for the tip to get rid of `mkDerivation` @FRidh; this is WAY simpler!
