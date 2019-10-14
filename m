From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 08:33:42 +0000
Message-ID: <71105.rc334372603@nixpkgs.nixlore.dev>
In-Reply-To: <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334372603
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,137 @@
> [...]
> +        defaultText = "pkgs.ppp";
> +        type = types.package;
> +        description = "pppd package to use.";
> +      };
> +
> +      peers = mkOption {
> +        default = {};
> +        type = types.loaOf (types.submodule (

`loaOf` should be being deprecated. See https://github.com/NixOS/nixpkgs/pull/63103 . I would use `attrsOf` here but if you might need multiple submodules per name (or if ordering matters) then use list
