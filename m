From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Tue, 13 Nov 2018 13:34:31 +0000
Message-ID: <48116.rc233038290@nixpkgs.nixlore.dev>
In-Reply-To: <48116.rc232963891@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev> <48116.rc232963891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#discussion_r233038290
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk-icon-cache.nix b/nixos/modules/config/gtk/gtk-icon-cache.nix
> @@ -0,0 +1,86 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +{
> +  options = {
> +    gtk.iconCache.enable = mkOption {
> +      type = types.bool;
> +      default = true;

No, please don't go back to that, making the dependency explicit is the main reason I like this!
