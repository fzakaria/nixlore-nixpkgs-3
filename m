From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: replace nixos-install by nix-env calls
Date: Sun, 06 Oct 2019 00:40:49 +0000
Message-ID: <70027.rc331766384@nixpkgs.nixlore.dev>
In-Reply-To: <70027.patch.e9bf955fd6d5@nixpkgs.nixlore.dev>
References: <70027@nixpkgs.nixlore.dev> <70027.patch.e9bf955fd6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70027#discussion_r331766384
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -180,9 +180,17 @@ let format' = format; in let
>      export NIX_STATE_DIR=$TMPDIR/state
>      nix-store --load-db < ${closureInfo}/registration
> 
> -    echo "running nixos-install..."
> -    nixos-install --root $root --no-bootloader --no-root-passwd \
> -      --system ${config.system.build.toplevel} --channel ${channelSources} --substituters ""
> +    mkdir -m 0755 -p "$root/etc"
> +    touch "$root/etc/NIXOS"

Why is `NIXOS` in allcaps?
