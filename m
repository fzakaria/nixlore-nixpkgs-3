From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 21:57:36 +0000
Message-ID: <53843.rc356299972@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356299972
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -81,9 +81,7 @@ in
>  
>      services.xserver.displayManager.lightdm.greeters.pantheon.enable = mkDefault true;
>  
> -    # If not set manually Pantheon session cannot be started
> -    # Known issue of https://github.com/NixOS/nixpkgs/pull/43992
> -    services.xserver.desktopManager.default = mkForce "pantheon";
> +    services.xserver.displayManager.defaultSession = "pantheon";

I'm not sure if this is needed anymore, or if it has any effects on https://github.com/elementary/greeter/issues/368
