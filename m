From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Thu, 28 Feb 2019 23:44:20 +0000
Message-ID: <47764.rc261432110@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc261425031@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc261425031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r261432110
X-GitHub-Login: laMudri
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

More thoroughly, the motivation for including the word `symbols` is:
1) Future work might make the files in `compat/`, `geometry/`, `keycodes/`, and `types/` customisable in this options block. So the file in `symbols/` is not necessarily the whole layout. (I'm not sure what these files do, but in principle at least they might be customisable. Who knows what the future might bring?)
2) `symbols` is xkb jargon, which might be helpful to see for a user who is trying to work out what to put in this file. As @Infinisil's test case showed, it's not obvious that `layoutFile` is just for symbols, and not for other stuff too.
