From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Fri, 07 Feb 2020 13:14:29 +0000
Message-ID: <68897.rc376382731@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.8f86624ac95d@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.8f86624ac95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r376382731
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -225,16 +245,47 @@ if [ -z "$_NIXOS_REBUILD_REEXEC" ]; then
> [...]
> +if [[ -n $flake ]]; then
> +    flake=$(nix flake info --json "${extraBuildFlags[@]}" "${lockFlags[@]}" -- "$flake" | jq -r .url)
> +fi
> +
>  # Find configuration.nix and open editor instead of building.
> +# FIXME: handle flakes
>  if [ "$action" = edit ]; then
>      NIXOS_CONFIG=${NIXOS_CONFIG:-$(nix-instantiate --find-file nixos-config)}

```suggestion
    NIXOS_CONFIG=${flake:$flake/flake.nix}
    NIXOS_CONFIG=${NIXOS_CONFIG:-$(nix-instantiate --find-file nixos-config)}
```
to handle the flake case
