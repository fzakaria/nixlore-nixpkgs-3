From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adwaita-qt: 1.0 -> 1.1.0
Date: Fri, 09 Aug 2019 14:56:54 +0000
Message-ID: <65913.rc312519112@nixpkgs.nixlore.dev>
In-Reply-To: <65913.rc312321325@nixpkgs.nixlore.dev>
References: <65913@nixpkgs.nixlore.dev> <65913.rc312321325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65913#discussion_r312519112
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/adwaita-qt.nix b/nixos/modules/config/adwaita-qt.nix
> @@ -0,0 +1,30 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +{
> +  options = {
> +    adwaita-qt.enable = mkOption {

I've just realized that the correct module is in home-manager
* https://github.com/rycee/home-manager/blob/95d55b8da152f1efffb7713c82ead83a3fcf476d/modules/misc/qt.nix#L29

This just needs a new option `style` so we can set the Qt style to `adwaita-qt`.

so
* `qt.platformTheme`
* `qt.style`
