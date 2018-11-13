From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Tue, 13 Nov 2018 12:40:00 +0000
Message-ID: <48116.rc233020319@nixpkgs.nixlore.dev>
In-Reply-To: <48116.rc232963891@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev> <48116.rc232963891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#discussion_r233020319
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

Before this PR, in the `system-path` module, there was not an explicit dependency on `gtk3`, and the `hicolor` icon theme cache was being built with
```
          if [ -x $out/bin/gtk-update-icon-cache -a -f $out/share/icons/hicolor/index.theme ]; then
              $out/bin/gtk-update-icon-cache $out/share/icons/hicolor
          fi
```
That is, the cache was being built only if `gtk-update-icon-cache` was available on the system.

Would it be reasonable to keep this approach in the new `gtk` module? I am not sure.
