From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 13:18:20 +0000
Message-ID: <80724.rc382576060@nixpkgs.nixlore.dev>
In-Reply-To: <80724.patch.e744c47db5fe@nixpkgs.nixlore.dev>
References: <80724@nixpkgs.nixlore.dev> <80724.patch.e744c47db5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724#discussion_r382576060
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -281,7 +282,7 @@ fi
>  
>  # Resolve the flake.
>  if [[ -n $flake ]]; then
> -    flake=$(nix flake info --json "${extraBuildFlags[@]}" "${lockFlags[@]}" -- "$flake" | jq -r .url)
> +    flake=$($NIX flake info --json "${extraBuildFlags[@]}" "${lockFlags[@]}" -- "$flake" | jq -r .url)

This also requires the `flakes` experimental feature. In any case, I think the user should affirmatively enable this in `nix.conf` themselves. Otherwise it kind of defeats the point of `experimental-features`, which is to make people aware of the fact that they're using an experimental feature.
