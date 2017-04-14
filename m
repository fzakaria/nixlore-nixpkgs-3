From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Fri, 14 Apr 2017 23:54:44 +0000
Message-ID: <23026.rc111651320@nixpkgs.nixlore.dev>
In-Reply-To: <23026.rc111300521@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.rc111300521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111651320
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -130,120 +98,58 @@ if [ ! -e "$mountPoint/$NIXOS_CONFIG" ] && [ -z "$closure" ]; then
> [...]
> -
> -
>  # Builds will use users that are members of this group
>  extraBuildFlags+=(--option "build-users-group" "$buildUsersGroup")
>  
> -
>  # Inherit binary caches from the host
> +# TODO: will this still work with Nix 1.12 now that it has no perl? Probably not...

Note that I've switched `nixos-prepare-root` to `nixUnstable`, but still haven't tested using `nixUnstable` on `nixos-install`. I don't think that hurts this and I don't want to force more `nixUnstable` than we need.
