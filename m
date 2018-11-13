From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Tue, 13 Nov 2018 10:42:15 +0000
Message-ID: <48116.rc232983754@nixpkgs.nixlore.dev>
In-Reply-To: <48116.rc232963891@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev> <48116.rc232963891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#discussion_r232983754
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

We could set it to true in `xserver.nix`. I did something similar for the XDG modules, but I wasn't brave enough to make the default be false, because no doubt some people are running with weird systems but still want GTK icons.

Could we not just set it to false in the installer?
