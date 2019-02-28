From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Thu, 28 Feb 2019 23:16:11 +0000
Message-ID: <47764.rc261425347@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc261425031@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc261425031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r261425347
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,156 @@
> [...]
> +          (Use ISO 639-2 codes, for example: "eng" for english)
> +        '';
> +      };
> +
> +      layoutFile = mkOption {
> +        type = types.path;
> +        description = "The path to the layout file.";
> +      };

And @laMudri pointed out that if it's such a symbols file, this option should be called `symbolsFile` instead. I didn't realize this earlier.
