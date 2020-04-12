From: "jerome-diver" <jerome-diver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Sun, 12 Apr 2020 08:22:54 +0000
Message-ID: <66859.rc407164903@nixpkgs.nixlore.dev>
In-Reply-To: <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r407164903
X-GitHub-Login: jerome-diver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
> @@ -0,0 +1,156 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = (config.services.xserver.desktopManager.xfce.enable == false);
> +        message = "You cannot enable both Xfce 4.12 and Xfce 4.14. Please use either services.xserver.desktopManager.xfce4-14.enable or services.xserver.desktopManager.xfce.enable standalone.";

@conferno yes sure, i'm pretty new nixos user, but i do understand it.
But this situation, i think, is a very good experience to show that this can happen (and will happen again).
I also don't understand if it is possible to increase the code to get this requirement to add version selection on this way (who seems to be clearer).
The subject i'm trying to talking about is not to define if it is an exception but if it is possible to to add a clear method to select a version of a package and much more, a group of packages. And by the way to add a "version" tag control inside.

1. Possible or not ? (and why)

1. Good idea or not (and why) ?

The idea is born, because the situation (exceptional or not) exist.
