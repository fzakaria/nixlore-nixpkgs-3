From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Tue, 13 Nov 2018 09:48:38 +0000
Message-ID: <48116.rc232963891@nixpkgs.nixlore.dev>
In-Reply-To: <48116.patch.39a9b865b57a@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev> <48116.patch.39a9b865b57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#discussion_r232963891
X-GitHub-Login: aszlig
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

Okay, so this broke the installer tests and while it would be trivial to just add `gtk3` to the system closure, I think this should only default to `true` if the user really has a graphical setup, eg. not on a headless server system.
