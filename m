From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Mon, 19 Aug 2019 15:06:53 +0000
Message-ID: <66859.rc315261769@nixpkgs.nixlore.dev>
In-Reply-To: <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r315261769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    # Enable helpful DBus services.
> +    services.udisks2.enable = true;
> +    security.polkit.enable = true;
> +    services.accounts-daemon.enable = true;
> +    services.upower.enable = config.powerManagement.enable;
> +    services.gnome3.glib-networking.enable = true;
> +    services.gnome3.gvfs.enable = true;

This might be a regression, as `xfce` wants to use lighter gvfs:

https://github.com/NixOS/nixpkgs/blob/93a03177f25d86757d484340c51745b66a88ffc6/pkgs/desktops/xfce/default.nix#L13
