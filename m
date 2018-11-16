From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Fri, 16 Nov 2018 20:24:02 +0000
Message-ID: <48116.rc234337070@nixpkgs.nixlore.dev>
In-Reply-To: <48116.rc232963891@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev> <48116.rc232963891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#discussion_r234337070
X-GitHub-Login: romildo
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

Probably the armv6 stuff is a separate issue which should be addressed in the appropriate place.
