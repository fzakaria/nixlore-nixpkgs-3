From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/swap: allow using fallocate for swapfiles
Date: Tue, 22 Dec 2026 14:16:50 +0000
Message-ID: <589996.rc5018510231@nixpkgs.nixlore.dev>
In-Reply-To: <589996.patch.9a38de3cb3ae@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev> <589996.patch.9a38de3cb3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#discussion_r5018510231
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141650.OANzd7iDPaJRUXYVJ1UuQ605UYyJqu68WNWTtvBEfBM@z>

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -311,9 +326,19 @@ in
>                      truncate --size 0 "$DEVICE"
>                      chattr +C "$DEVICE" 2>/dev/null || true
>  
> -                    echo "Creating swap file using dd and mkswap."
>                      mkdir -p "$(dirname "$DEVICE")"

Just saw this but we probably *don't* want to truncate before the `mkdir`. Moving the mkdir up should fix this, which I assume is a latent bug.
