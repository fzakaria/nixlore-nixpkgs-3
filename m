From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Fri, 13 Jul 2018 07:59:53 +0000
Message-ID: <42610.rc202272004@nixpkgs.nixlore.dev>
In-Reply-To: <42610.rc202270599@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev> <42610.rc202270599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#discussion_r202272004
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
> @@ -63,11 +34,23 @@ with lib;
>        Icon=text-html
>      '';
>  
> +    # Replace default gparted desktop file with one that does "sudo gparted"

But these entries would not be visible any more since gnome doesn't read `~/Desktop`.
