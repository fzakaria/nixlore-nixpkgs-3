From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Fri, 04 Oct 2019 12:07:33 +0000
Message-ID: <70276.rc331468310@nixpkgs.nixlore.dev>
In-Reply-To: <70276.rc331394007@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev> <70276.rc331394007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#discussion_r331468310
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/theming.nix b/nixos/modules/config/theming.nix
> @@ -0,0 +1,332 @@
> [...]
> +            ++ optionalPackage gcfg.iconTheme;
> +
> +        environment.etc."xdg/gtk-2.0/gtkrc".text =
> +          concatStringsSep "\n" (
> +            mapAttrsToList toGtk2Ini settings
> +          );
> +
> +        environment.etc."xdg/gtk-3.0/settings.ini".text =

Sorry, it does work: I was confusing `gtk.css` with `settings.ini`. That is not loaded from /etc/xdg/gtk-3.0, unfortunately.
