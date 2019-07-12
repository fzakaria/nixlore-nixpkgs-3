From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg: add portal option
Date: Fri, 12 Jul 2019 02:32:07 +0000
Message-ID: <64575.rc302807491@nixpkgs.nixlore.dev>
In-Reply-To: <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
References: <64575@nixpkgs.nixlore.dev> <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64575#discussion_r302807491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -0,0 +1,38 @@
> +{ config, pkgs ,lib ,... }:
> +with lib;
> +{
> +  options.xdg.portal = {
> +    enable =
> +      mkEnableOption "<link xlink:href='https://github.com/flatpak/xdg-desktop-portal'>xdg desktop integration</link>"//{
> +        default = true;

I don't see why this should be default enabled, the other option wasn't
