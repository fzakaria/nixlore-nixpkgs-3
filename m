From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add edit command
Date: Sun, 24 Feb 2019 11:23:35 +0000
Message-ID: <56241.rc259615493@nixpkgs.nixlore.dev>
In-Reply-To: <56241.rc259586066@nixpkgs.nixlore.dev>
References: <56241@nixpkgs.nixlore.dev> <56241.rc259586066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56241#discussion_r259615493
X-GitHub-Login: LnL7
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

Didn't know that was exposed on the cli.
