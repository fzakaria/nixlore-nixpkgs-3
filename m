From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Sun, 25 Aug 2019 23:01:32 +0000
Message-ID: <67466.rc317418363@nixpkgs.nixlore.dev>
In-Reply-To: <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317418363
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -45,10 +47,19 @@ let
> [...]
>  
>    options = {
>  
> +    services.gnome3 = {
> +      core-os-services.enable = mkEnableOption "essential services for GNOME3";
> +      core-shell.enable = mkEnableOption "GNOME Shell services";
> +      core-utilities.enable = mkEnableOption "GNOME core utilities";
> +      games.enable = mkEnableOption "GNOME games";

I wanted to document what packages get enabled with `relatedPackages` but I need some sort of hack like
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L253

It would also be nice in the case of `core-utilities` if there's a convenient way to show what `programs` options get enabled.
