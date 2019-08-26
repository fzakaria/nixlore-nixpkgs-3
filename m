From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Mon, 26 Aug 2019 09:15:24 +0000
Message-ID: <67466.rc317520086@nixpkgs.nixlore.dev>
In-Reply-To: <67466.rc317476652@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.rc317476652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317520086
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -121,138 +132,194 @@ in {
> [...]
> +      systemd.packages = [ pkgs.gnome3.vino ];
> +      services.dbus.packages =
> +        optional config.services.printing.enable pkgs.system-config-printer;
> +
> +      services.geoclue2.enable = mkDefault true;
> +      services.geoclue2.enableDemoAgent = false; # GNOME has its own geoclue agent
> +
> +      services.geoclue2.appConfig."gnome-datetime-panel" = {

This was a translation of the upstream geoclue config, I don't see binaries like this anywhere in `gnome-panel`. I guess I'll keep them for gnome flashback since they're definitely not needed in Gnome 3.
