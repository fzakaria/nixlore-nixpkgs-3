From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Fri, 08 Sep 2017 13:10:42 +0000
Message-ID: <28777.rc137786302@nixpkgs.nixlore.dev>
In-Reply-To: <28777.rc137580143@nixpkgs.nixlore.dev>
References: <28777@nixpkgs.nixlore.dev> <28777.rc137580143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777#discussion_r137786302
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -102,16 +102,37 @@ fi
> [...]
>  # Inherit binary caches from the host
> -# TODO: will this still work with Nix 1.12 now that it has no perl? Probably not... 
> +# TODO: will this still work with Nix 1.12 now that it has no perl? Probably not...
>  binary_caches="$(@perl@/bin/perl -I @nix@/lib/perl5/site_perl/*/* -e 'use Nix::Config; Nix::Config::readConfig; print $Nix::Config::config{"binary-caches"};')"
>  extraBuildFlags+=(--option "binary-caches" "$binary_caches")
>  
>  nixpkgs="$(readlink -f "$(nix-instantiate --find-file nixpkgs)")"
>  export NIX_PATH="nixpkgs=$nixpkgs:nixos-config=$mountPoint/$NIXOS_CONFIG"

I _think_ that's what it used to do. In case you're missing context, I basically rewrote how `nixos-install` worked a couple of months ago, and forgot to support the `--chroot` option at the time. This is me just bringing it back to life, not trying to do anything fancy.
