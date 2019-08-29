From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change ISO image defaults
Date: Thu, 29 Aug 2019 21:55:05 +0000
Message-ID: <67305.rc319288017@nixpkgs.nixlore.dev>
In-Reply-To: <67305.rc316932701@nixpkgs.nixlore.dev>
References: <67305@nixpkgs.nixlore.dev> <67305.rc316932701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67305#discussion_r319288017
X-GitHub-Login: adisbladis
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

If anything that means `libinput` should be the default for `plasma5`. 
Not enabling `libinput` by default on our install media makes a lot of input devices feel strange or just plain won't work.
