From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Mon, 26 Aug 2019 07:10:51 +0000
Message-ID: <67466.rc317476652@nixpkgs.nixlore.dev>
In-Reply-To: <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317476652
X-GitHub-Login: jtojnar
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

The panels are from Flashback, re not they?
