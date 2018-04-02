From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Fix environment type -> allows overriding
Date: Mon, 02 Apr 2018 22:45:16 +0000
Message-ID: <38356.rc178670999@nixpkgs.nixlore.dev>
In-Reply-To: <38356.patch.e9fc2558f951@nixpkgs.nixlore.dev>
References: <38356@nixpkgs.nixlore.dev> <38356.patch.e9fc2558f951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38356#discussion_r178670999
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
> @@ -217,7 +217,7 @@ in rec {
>  
>      environment = mkOption {
>        default = {};
> -      type = types.attrs; # FIXME
> +      type = with types; attrsOf (nullOr (either str package));

I'm using `str | package` because `str` doesn't match derivations, which are used as values in nixpkgs, and can still be converted to strings.
