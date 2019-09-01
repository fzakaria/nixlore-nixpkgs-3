From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Sun, 01 Sep 2019 01:08:35 +0000
Message-ID: <67667.rc319740380@nixpkgs.nixlore.dev>
In-Reply-To: <67667.rc319703965@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev> <67667.rc319703965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#discussion_r319740380
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -344,6 +346,21 @@ in
>                in case multiple languages must be supported.
>              '';
>            };
> +
> +          emoji = mkOption {
> +            type = types.listOf types.str;
> +            default = ["Noto Color Emoji"];

So let's say the newer fontconfig gets merged, will the priority in the default config be higher but still lower than this? If so I'll make note of this in the issue tracker.
