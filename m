From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Sun, 29 Sep 2019 01:13:17 +0000
Message-ID: <46997.rc329333036@nixpkgs.nixlore.dev>
In-Reply-To: <46997.rc329331913@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev> <46997.rc329331913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#discussion_r329333036
X-GitHub-Login: worldofpeace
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

I found breeze/devices/64/video-display.svg the most suitable.
I mostly wanted something like just a blank monitor, or communicates a tty.
