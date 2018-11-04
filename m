From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Sun, 04 Nov 2018 17:14:45 +0000
Message-ID: <49734.rc230597077@nixpkgs.nixlore.dev>
In-Reply-To: <49734.rc230584958@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.rc230584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r230597077
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -0,0 +1,103 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        If enabled, run dockd as a systemd user service.
> +      '';
> +    };
> +
> +    dockedConfPath = mkOption {

Thank you for your comment.

About the configs... dockd  has two config files

1. The `docked.conf` this file has to be _writable_ to be set with `dockd --config docked` (executed by the user running under the graphical session), this command captures the current monitor/screens configuration in `xrandr` and create an ini file with those values. (on a predefined location *hard coded* in the executable)

2. The `undocked.conf` this file has to be _writable_ to be set with `dockd --config undocked` (executed by the user running under the graphical session), this command captures the current monitor/screens configuration in `xrandr` and create an ini file with those values (on a predefined location *hard coded* in the executable). Basically this is the same as (1) but the result will be written into another path.

And two _hooks_/_executables_:

1. The `dock.hook` script/executable, it will be executed when the laptop gets removed from the dock, you can put any arbitrary command in this file.
 
 2. The `undock.hook` script/executable, it will be executed when the laptop gets removed from the dock, you can put any arbitrary command in this file.

I'm not familiar with the options to manage an etc file.. but that seems like a potential good solution, the only problem is that, if you want to change the configuration (`dockd --config docked|undocked`) the user would need to copy those new values into the `configuration.nix` otherwise the changes will be overridden on the next `nixos-rebuild`.
