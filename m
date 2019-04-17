From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 14:26:08 +0000
Message-ID: <58464.rc276268680@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276236232@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276236232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276268680
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,153 @@
> [...]
> +        description = "Run the kernel RNG entropy seeding script from the Digital Ocean vendor data";
> +        wantedBy = [ "multi-user.target" ];
> +        path = [ pkgs.curl pkgs.mpack ];
> +        script = ''
> +          set -e
> +          TEMPDIR=$(mktemp -d)
> +          curl --retry-connrefused http://169.254.169.254/metadata/v1/vendor-data | munpack -C $TEMPDIR
> +          $TEMPDIR/entropy-seed

I think it is the curl not getting data, which is causing munpack to fail. But I'll have to try it again after work.

It didn't seem to be stopping the base system from coming up from the image, but if I build a system closure that imports digital-ocean-config.nix (I was trying this for my website) and I don't turn off the entropy seed fetcher, it gives an error when switching to it.
