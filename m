From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 02:32:28 +0000
Message-ID: <23026.rc111300607@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111300607
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -130,120 +98,58 @@ if [ ! -e "$mountPoint/$NIXOS_CONFIG" ] && [ -z "$closure" ]; then
> [...]
>  
> -
>  # Inherit binary caches from the host
> +# TODO: will this still work with Nix 1.12 now that it has no perl? Probably not... 
>  binary_caches="$(@perl@/bin/perl -I @nix@/lib/perl5/site_perl/*/* -e 'use Nix::Config; Nix::Config::readConfig; print $Nix::Config::config{"binary-caches"};')"
>  extraBuildFlags+=(--option "binary-caches" "$binary_caches")
>  
> +nixpkgs="$(readlink -f $(nix-instantiate --find-file nixpkgs))"

strictly speaking should probably have quotes around the inner `$()`
