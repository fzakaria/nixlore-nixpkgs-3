From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Mon, 19 Aug 2019 01:35:24 +0000
Message-ID: <66859.rc315015114@nixpkgs.nixlore.dev>
In-Reply-To: <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r315015114
X-GitHub-Login: worldofpeace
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

The concern is mostly trying to start session where the last was 4.14 and then logging in as 4.12.
I'm assuming that some sort of migration happens for 4.12 -> 4.14 but no reversion.
