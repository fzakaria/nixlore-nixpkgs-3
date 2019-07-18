From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg: add portal option
Date: Thu, 18 Jul 2019 23:33:14 +0000
Message-ID: <64575.rc305153889@nixpkgs.nixlore.dev>
In-Reply-To: <64575.rc302807491@nixpkgs.nixlore.dev>
References: <64575@nixpkgs.nixlore.dev> <64575.rc302807491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64575#discussion_r305153889
X-GitHub-Login: pasqui23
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

True default would fix https://github.com/NixOS/nixpkgs/issues/53454
