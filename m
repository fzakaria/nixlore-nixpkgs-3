From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Sun, 25 Aug 2019 23:37:49 +0000
Message-ID: <67466.rc317419707@nixpkgs.nixlore.dev>
In-Reply-To: <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317419707
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -186,73 +148,170 @@ in {
> [...]
> +      services.gnome3.tracker.enable = mkDefault true;
> +      services.hardware.bolt.enable = mkDefault true;
> +      services.packagekit.enable = mkDefault true;
> +      services.udisks2.enable = true;
> +      services.upower.enable = config.powerManagement.enable;
> +      services.xserver.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
> +
> +      xdg.portal.enable = true;

This might be `mkDefault`.
