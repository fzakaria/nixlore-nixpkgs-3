From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Sun, 29 Sep 2019 00:15:40 +0000
Message-ID: <46997.rc329331913@nixpkgs.nixlore.dev>
In-Reply-To: <46997.patch.489548310fa1@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev> <46997.patch.489548310fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#discussion_r329331913
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -284,6 +284,14 @@ let
>          ${buildMenuAdditionalParamsGrub2 config "video=1920x1080@60"}
>        }
>  
> +      # If we boot into a graphical environment where X is autorunned
> +      # and always crashes, it makes the media unusable. Allow the user
> +      # to disable this.
> +      submenu "Disable display-manager" --class quirk-disable-displaymanager {

We can introduce an icon, if desired, and if one can be composed. They are composed from the [breeze icon theme](https://github.com/KDE/breeze-icons). If you see something in it that can be adapted, or used as an inspiration I can look into [adding it to the relevant artwork](https://github.com/NixOS/nixos-artwork/tree/master/bootloader/grub2-installer).
