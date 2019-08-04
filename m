From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sun, 04 Aug 2019 11:09:59 +0000
Message-ID: <65860.rc310382159@nixpkgs.nixlore.dev>
In-Reply-To: <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310382159
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -0,0 +1,47 @@
> [...]
> +          inactivity is disabled.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.xserver.desktopManager.session = [ {

I'm seeing that we have an upstream xsession at `share/xsessions/surf-display.desktop`.

You should be able to do
```nix
services.xserver.displayManager.extraSessionFilePackages = [
  pkgs.surf-display
];
```
and remove all of this.


I'd then just set the environment variables with `environment.variables.*`.
