From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules: add greenclip user service
Date: Mon, 22 Jul 2019 02:56:28 +0000
Message-ID: <54913.rc305659130@nixpkgs.nixlore.dev>
In-Reply-To: <54913.patch.c3056f5962f5@nixpkgs.nixlore.dev>
References: <54913@nixpkgs.nixlore.dev> <54913.patch.c3056f5962f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54913#discussion_r305659130
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/greenclip.nix b/nixos/modules/services/misc/greenclip.nix
> @@ -0,0 +1,31 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.greenclip;
> +in {
> +
> +  options.services.greenclip = {
> +    enable = mkEnableOption "Whether to enable the greenclip daemon that will listen to selections";

mkEnableOption is defined as ```
  mkEnableOption =
    # Name for the created option
    name: mkOption {
    default = false;
    example = true;
    description = "Whether to enable ${name}.";
    type = lib.types.bool;
  };

```
so the current value is not good. "Greenclip daemon" should be enough ?
