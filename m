From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhab: init at 2.5.9 and NixOS module [WIP]
Date: Mon, 20 Apr 2020 23:54:47 +0000
Message-ID: <63814.rc411770633@nixpkgs.nixlore.dev>
In-Reply-To: <63814.rc411497968@nixpkgs.nixlore.dev>
References: <63814@nixpkgs.nixlore.dev> <63814.rc411497968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63814#discussion_r411770633
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openhab.nix b/nixos/modules/services/home-automation/openhab.nix
> @@ -0,0 +1,372 @@
> [...]
> +    enable = mkEnableOption "OpenHAB - home automation";
> +
> +    package = mkOption {
> +      default = pkgs.openhab;
> +      type = types.package;
> +      example = literalExample ''
> +        pkgs.openhab.override {
> +          withAddons = true;

I'm using this module with `withAddons` - it's definitely there.
