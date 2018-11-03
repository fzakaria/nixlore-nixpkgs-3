From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-beta module: add missing pieces
Date: Sat, 03 Nov 2018 12:49:30 +0000
Message-ID: <49687.rc230554129@nixpkgs.nixlore.dev>
In-Reply-To: <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
References: <49687@nixpkgs.nixlore.dev> <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49687#discussion_r230554129
X-GitHub-Login: ghost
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

Needed to make dbus dependend programs to work (like libnotify notifications). Also official wiki recommends launching via dbus-launch for one particular case https://github.com/swaywm/sway/wiki#im-not-using-logind-but-still-want-dbuspolkitpower-management-to-work
