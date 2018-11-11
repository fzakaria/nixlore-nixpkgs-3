From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options to build disk image function
Date: Sun, 11 Nov 2018 21:18:34 +0000
Message-ID: <50239.rc232504799@nixpkgs.nixlore.dev>
In-Reply-To: <50239.patch.41556ec62621@nixpkgs.nixlore.dev>
References: <50239@nixpkgs.nixlore.dev> <50239.patch.41556ec62621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50239#discussion_r232504799
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -178,7 +184,7 @@ let format' = format; in let
>      nix-store --load-db < ${closureInfo}/registration
> 
>      echo "running nixos-install..."
> -    nixos-install --root $root --no-bootloader --no-root-passwd \
> +    nixos-install${suffix} --root $root --no-bootloader --no-root-passwd \

I think this is a bug. It shouldn't have a suffix & that's not documented anywhere. It must come from how make-derivation overrides name:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L180-L186
