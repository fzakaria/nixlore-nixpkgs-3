From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swap: extend randomEncryption to plainOpen and ability to select cipher
Date: Sat, 08 Jul 2017 18:45:28 +0000
Message-ID: <25999.rc126287861@nixpkgs.nixlore.dev>
In-Reply-To: <25999.rc126275576@nixpkgs.nixlore.dev>
References: <25999@nixpkgs.nixlore.dev> <25999.rc126275576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25999#discussion_r126287861
X-GitHub-Login: ghost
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

making the cipher enumerable / computable would make this option much more complex because there are lots of different possible values (and those may change over time when cryptsetup gets updates), even though only a few of them are commonly used.

just to give some common examples:
- aes-xts-plain64
- serpent-xts-plain64
- twofish-xts-plain64
- aes-cbc-essiv:sha256
- serpent-cbc-essiv:sha256
- twofish-cbc-essiv:sha256

so basically it is `(aes|serpent|twofish)-(cbc|xts)-(plain64|essiv:[hashalgo])` and depending on cbc or xts the key size varies.

CBC: 128 or 256 bit
XTS: 256 or 512 bit

And depending on compile- and runtime options the available hashing algorithms are SHA1, SHA256, SHA512, ripemd160 and whirlpool

So this is just the param `--cipher` which gets passed to cryptsetup. And like for other applications in NixOS you can pass invalid values too.
