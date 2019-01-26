From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sat, 26 Jan 2019 01:44:28 +0000
Message-ID: <47764.rc251182586@nixpkgs.nixlore.dev>
In-Reply-To: <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r251182586
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,154 @@
> [...]
> +          A list of languages provided by the layout.
> +          (Use ISO 639-2 codes, for example: "eng" for english)
> +        '';
> +      };
> +
> +      filepath = mkOption {
> +        type = types.path;
> +        description = "The path to the layout file.";

Oh actually one more thing: you should add some info on the format of this file, maybe link to https://wiki.archlinux.org/index.php/X_KeyBoard_extension#Basic_examples (specifically mention that it expects an `xkb_symbols` section)
