From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Fix environment type -> allows overriding
Date: Wed, 04 Apr 2018 20:07:13 +0000
Message-ID: <38356.rc179266482@nixpkgs.nixlore.dev>
In-Reply-To: <38356.rc178670999@nixpkgs.nixlore.dev>
References: <38356@nixpkgs.nixlore.dev> <38356.rc178670999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38356#discussion_r179266482
X-GitHub-Login: LnL7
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

I ran an evaluation of all of the tests, nothing failed because of the more restrictive type.
