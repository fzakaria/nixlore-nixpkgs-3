From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swap: extend randomEncryption to plainOpen and ability to select cipher
Date: Sat, 08 Jul 2017 05:59:34 +0000
Message-ID: <25999.rc126275576@nixpkgs.nixlore.dev>
In-Reply-To: <25999@nixpkgs.nixlore.dev>
References: <25999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25999#discussion_r126275576
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -5,6 +5,52 @@ with lib;
> [...]
> +          the partition is encrypted. Best to use /dev/disk/by-partuuid/…
> +        '';
> +      };
> +
> +      cipher = mkOption {
> +        default = "aes-xts-plain64";
> +        example = "serpent-xts-plain64";
> +        type = types.str;

Isn't the set of ciphers enumerable and computable?
