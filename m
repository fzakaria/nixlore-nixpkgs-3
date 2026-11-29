From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/swap: allow using fallocate for swapfiles
Date: Sun, 29 Nov 2026 12:34:56 +0000
Message-ID: <589996.rc4731397914@nixpkgs.nixlore.dev>
In-Reply-To: <589996.rc4642879680@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev> <589996.rc4642879680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#discussion_r4731397914
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129123456.Sp3tn9fNcFUT-X9OuKKPLUsQEFOAtOmUqYN0AHqcnP0@z>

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

I'd missed this as well, but as it turns out, the current implementation already avoids using `dd` for devices entirely via `! -b`:

```bash
if [[ ! -b "$DEVICE" && "${toString sw.size}" != "$currentSize" ]]; then
  # ...
fi
```

I've removed `sw.isDevice` from the conditional and adapted the option to take an enum instead, and I've also improved the description.
