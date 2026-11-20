From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/swap: allow using fallocate for swapfiles
Date: Fri, 20 Nov 2026 13:16:44 +0000
Message-ID: <589996.rc4642879680@nixpkgs.nixlore.dev>
In-Reply-To: <589996.patch.9a38de3cb3ae@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev> <589996.patch.9a38de3cb3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#discussion_r4642879680
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120131644.CEGyQvmhjJhEc7Vtg9BolgXK7o-hdyR2-rxuYXcM8CY@z>

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -311,9 +322,19 @@ in
>                      truncate --size 0 "$DEVICE"
>                      chattr +C "$DEVICE" 2>/dev/null || true
>  
> -                    echo "Creating swap file using dd and mkswap."
>                      mkdir -p "$(dirname "$DEVICE")"
> -                    dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
> +                    ${
> +                      if sw.isDevice || sw.zeroize then

Is there any reason to force, devices to be zeroed? Could we just not write to it in his case?
