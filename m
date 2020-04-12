From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: make autoLogin options independent of DM type
Date: Sun, 12 Apr 2020 18:46:26 +0000
Message-ID: <85065.rc407237445@nixpkgs.nixlore.dev>
In-Reply-To: <85065.patch.490cd7889e36@nixpkgs.nixlore.dev>
References: <85065@nixpkgs.nixlore.dev> <85065.patch.490cd7889e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85065#discussion_r407237445
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -37,6 +37,12 @@ let
> [...]
>  
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "xserver" "displayManager" "gdm" "autoLogin" "enable" ]
> +      "Set the option `services.xserver.displayManager.autoLogin.enable' instead.")
> +    (mkRemovedOptionModule [ "services" "xserver" "displayManager" "gdm" "autoLogin" "user" ]
> +      "Set the option `services.xserver.displayManager.autoLogin.user' instead.")
> +  ];

20.03 is a GO https://discourse.nixos.org/t/go-no-go-meeting-nixos-20-03-markhor/6495/23?u=worldofpeace. So this change won't see that release.
