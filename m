From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Sat, 03 Nov 2018 14:36:08 +0000
Message-ID: <49147.rc230557150@nixpkgs.nixlore.dev>
In-Reply-To: <49147.patch.48daa12b5f28@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev> <49147.patch.48daa12b5f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#discussion_r230557150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -1,28 +1,38 @@
> [...]
> +    export IMAGEIO_NO_INTERNET="true"
> +    export HOME="$(mktemp -d)"
>      py.test
>    '';
>  
> -  # Tries to write in /var/tmp/.imageio
> -  doCheck = false;
> +  doCheck = true;

No need for this as it is the default for `buildPython*`.
