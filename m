From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 06 Feb 2020 17:30:05 +0000
Message-ID: <68897.rc375977175@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.8f86624ac95d@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.8f86624ac95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r375977175
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -225,16 +245,47 @@ if [ -z "$_NIXOS_REBUILD_REEXEC" ]; then
> [...]
> +
> +# Resolve the flake.
> +if [[ -n $flake ]]; then
> +    flake=$(nix flake info --json "${extraBuildFlags[@]}" "${lockFlags[@]}" -- "$flake" | jq -r .url)
> +fi
> +
>  # Find configuration.nix and open editor instead of building.
> +# FIXME: handle flakes

FIXME: handle flakes.
