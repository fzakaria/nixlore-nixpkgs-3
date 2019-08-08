From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 11:15:58 +0000
Message-ID: <66313.rc311981310@nixpkgs.nixlore.dev>
In-Reply-To: <66313.rc311967523@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev> <66313.rc311967523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#discussion_r311981310
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -8,6 +8,30 @@ with lib;
>  {
>    imports = [ ./installation-cd-base.nix ];
>  
> +  users.extraUsers.live = {
> +    isNormalUser = true;
> +    uid = 1000;
> +    extraGroups = [ "wheel" "networkmanager" "video" ];

I'm not sure. I think I'd have an issue on my own installation if I didn't use this. I've received guidance that this should be done, but I've yet to verify this.

I will find out :+1:
