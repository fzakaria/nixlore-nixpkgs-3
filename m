From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: GPG Smartcard support for luks encrypted volumes in initrd
Date: Mon, 13 May 2019 12:49:50 +0000
Message-ID: <60372.rc283328965@nixpkgs.nixlore.dev>
In-Reply-To: <60372.patch.fe7acaf4334d@nixpkgs.nixlore.dev>
References: <60372@nixpkgs.nixlore.dev> <60372.patch.fe7acaf4334d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60372#discussion_r283328965
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -275,16 +309,83 @@ let
> [...]
> +        else
> +            echo "No GPG Card found, falling back to normal open procedure"
> +            open_normally
> +        fi
> +    }
> +    ''}
> +
> +    ${if (luks.yubikeySupport && (yubikey != null)) || (luks.gpgSupport && (gpgCard != null)) then ''

So if there will be 10 or 20 HW ways how to open luks device, this IF will be endless ?
