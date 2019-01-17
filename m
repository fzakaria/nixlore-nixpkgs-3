From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Thu, 17 Jan 2019 11:09:11 +0000
Message-ID: <54083.rc248628236@nixpkgs.nixlore.dev>
In-Reply-To: <54083.rc248617586@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev> <54083.rc248617586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#discussion_r248628236
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -163,12 +164,12 @@ in {
> [...]
> -    environment.variables.GIO_EXTRA_MODULES = [ "${lib.getLib pkgs.gnome3.dconf}/lib/gio/modules"
> -                                                "${pkgs.gnome3.glib-networking.out}/lib/gio/modules"
> +    environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.gnome3.glib-networking.out}/lib/gio/modules"
>                                                  "${pkgs.gnome3.gvfs}/lib/gio/modules" ];
>      environment.systemPackages = pkgs.gnome3.corePackages ++ cfg.sessionPath
>        ++ (removePackagesByName pkgs.gnome3.optionalPackages config.environment.gnome3.excludePackages) ++ [
>        pkgs.xdg-user-dirs # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
> +      pkgs.gnome3.mutter # Give eg. gnome-control-center access to schema

It fetches (and sets) the keybindings from mutters schema. I can make the comment explicit that it's the keyboard panel functionality that require them.
