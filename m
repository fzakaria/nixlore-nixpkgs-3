From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Wed, 31 Oct 2018 15:39:41 +0000
Message-ID: <49147.rc229750059@nixpkgs.nixlore.dev>
In-Reply-To: <49147.patch.48daa12b5f28@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev> <49147.patch.48daa12b5f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#discussion_r229750059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -1,28 +1,36 @@
> [...]
>  
> -  # Tries to write in /var/tmp/.imageio
> -  doCheck = false;
> +  doCheck = true;
> +
> +  # For some reason, importing imageio also imports xml on Nix, see
> +  # https://github.com/imageio/imageio/issues/395
> +  patches = [ ./xml-extra-module.patch ];

Please use `postPatch` and `substituteInPlace` instead as a patch is rather overkill.

Maybe @FRidh has an idea why `xml` is imported.
