From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add edit command
Date: Sat, 23 Feb 2019 17:24:15 +0000
Message-ID: <56241.rc259586100@nixpkgs.nixlore.dev>
In-Reply-To: <56241.patch.49c4d61629a7@nixpkgs.nixlore.dev>
References: <56241@nixpkgs.nixlore.dev> <56241.patch.49c4d61629a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56241#discussion_r259586100
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -227,6 +227,13 @@ if [ -z "$_NIXOS_REBUILD_REEXEC" -a -n "$canRun" -a -z "$fast" ]; then
>      fi
>  fi
> 
> +# Find configuration.nix and open editor instead of building.
> +if [ "$action" = edit ]; then
> +    NIXOS_CONFIG=${NIXOS_CONFIG:-$(nix-instantiate --eval --strict -E '<nixos-config>')}
> +    exec "${EDITOR:-nano}" "$NIXOS_CONFIG"
> +    exit 1

I'm no bash guru, but I thought exec would relinquish all control, so this line won't ever be executed anyways (and won't be needed), or does it serve any purpose?
