From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change ISO image defaults
Date: Fri, 23 Aug 2019 00:09:10 +0000
Message-ID: <67305.rc316932701@nixpkgs.nixlore.dev>
In-Reply-To: <67305.patch.04bd834d691a@nixpkgs.nixlore.dev>
References: <67305@nixpkgs.nixlore.dev> <67305.patch.04bd834d691a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67305#discussion_r316932701
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
> @@ -13,9 +13,7 @@ with lib;
>        enable = true;
>        enableQt4Support = false;
>      };
> -
> -    # Enable touchpad support for many laptops.
> -    synaptics.enable = true;
> +    libinput.enable = true;

There's an issue here. The plasma5 module doesn't enable `libinput` so it will be inconsistent for users who install NixOS and use Plasma5.
