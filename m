From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway-beta: Improve the wrapper
Date: Sat, 01 Dec 2018 14:32:42 +0000
Message-ID: <51316.rc238065185@nixpkgs.nixlore.dev>
In-Reply-To: <51316.patch.062602d81e9b@nixpkgs.nixlore.dev>
References: <51316@nixpkgs.nixlore.dev> <51316.patch.062602d81e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51316#discussion_r238065185
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -7,8 +7,19 @@ let
> [...]
> +      export _SWAY_WRAPPER_ALREADY_EXECUTED=1
> +      ${cfg.extraSessionCommands}
> +    fi
> +
> +    if [ "$DBUS_SESSION_BUS_ADDRESS" ]; then
> +      export DBUS_SESSION_BUS_ADDRESS
> +      exec ${swayPackage}/bin/sway "$@"
> +    else

A possible alternative would be to drop `_SWAY_WRAPPER_ALREADY_EXECUTED` and put `${cfg.extraSessionCommands}` here (note: this also makes a difference if Sway is run from within an X11 session).
