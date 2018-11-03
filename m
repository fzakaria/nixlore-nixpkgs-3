From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-beta module: add missing pieces
Date: Sat, 03 Nov 2018 13:08:21 +0000
Message-ID: <49687.rc230554578@nixpkgs.nixlore.dev>
In-Reply-To: <49687.rc230554129@nixpkgs.nixlore.dev>
References: <49687@nixpkgs.nixlore.dev> <49687.rc230554129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49687#discussion_r230554578
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -5,6 +5,15 @@ with lib;
>  let
>    cfg = config.programs.sway-beta;
>    swayPackage = cfg.package;
> +
> +  swayWrapped = pkgs.writeShellScriptBin "sway" ''
> +    ${cfg.extraSessionCommands}
> +    exec ${pkgs.dbus.dbus-launch} --exit-with-session ${swayPackage}/bin/sway

I just packaged [`mako`](https://github.com/emersion/mako) in [my overlay][1] an hour ago and just noticed it wasn't working.

This patch fixes it. Thanks.

[1]: https://github.com/colemickens/nixpkgs-wayland/commit/5428f63e83c2e9ae98f2d90ae9d193b447c6ca7a
