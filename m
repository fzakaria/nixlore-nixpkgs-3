From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Tue, 20 Aug 2019 16:13:00 +0000
Message-ID: <66859.rc315779987@nixpkgs.nixlore.dev>
In-Reply-To: <66859.rc315257622@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.rc315257622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r315779987
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
> @@ -0,0 +1,159 @@
> [...]
> +      { assertion = (config.services.xserver.desktopManager.xfce.enable == false);
> +        message = "You cannot enable both Xfce 4.12 and Xfce 4.14. Please use either services.xserver.desktopManager.xfce4-14.enable or services.xserver.desktopManager.xfce.enable standalone.";
> +      }
> +    ];
> +
> +    environment.systemPackages = with pkgs.xfce4-14 // pkgs; [
> +      glib # for gsettings
> +      gtk2.out # gtk-update-icon-cache

I assumed it might've been possible since things still, although optionally, want gtk2?
