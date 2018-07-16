From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Support keyfile offsets
Date: Mon, 16 Jul 2018 20:23:41 +0000
Message-ID: <41425.rc202812163@nixpkgs.nixlore.dev>
In-Reply-To: <41425.rc192623731@nixpkgs.nixlore.dev>
References: <41425@nixpkgs.nixlore.dev> <41425.rc192623731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41425#discussion_r202812163
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -316,6 +317,19 @@ in
> [...]
>            };
>  
> +          keyFileOffset = mkOption {
> +            default = null;
> +            example = 4096;
> +            type = types.nullOr types.int;
> +            description = ''
> +              The offset of the key file. Use this  in combination with

I fixed what I think was wrong. "as the key" would be wrong because it's not actually used as key, but as key file. I hope you are happy with the changed version
