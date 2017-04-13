From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 02:36:08 +0000
Message-ID: <23026.rc111300950@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111300950
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -130,120 +98,58 @@ if [ ! -e "$mountPoint/$NIXOS_CONFIG" ] && [ -z "$closure" ]; then
> [...]
> +    # nix-store --export $base_closure $build_closure > $system_closure
>  else
> -    nixpkgs=""
> -    nixEnvAction="--set $closure"
> +    system_root=$closure
> +    # Create a temporary file ending in .closure (so nixos-prepare-root knows to --import it) to transport the store closure
> +    # to the filesytem we're preparing. Also delete it on exit!
> +    nix-store --export $closure > $system_closure

I think you may want `nix-store --export $(nix-store -qR $closure)` here
