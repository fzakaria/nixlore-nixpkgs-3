From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate: enable gvfs service
Date: Wed, 27 Feb 2019 23:17:47 +0000
Message-ID: <56469.rc260987795@nixpkgs.nixlore.dev>
In-Reply-To: <56469.patch.5e8dfa464533@nixpkgs.nixlore.dev>
References: <56469@nixpkgs.nixlore.dev> <56469.patch.5e8dfa464533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56469#discussion_r260987795
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
> @@ -98,10 +98,15 @@ in
> [...]
>      services.gnome3.gnome-keyring.enable = true;
> +    services.gnome3.gvfs.enable = true;
>      services.upower.enable = config.powerManagement.enable;
>  
>      security.pam.services."mate-screensaver".unixAuth = true;
>  
> +    environment.variables = {
> +      GIO_EXTRA_MODULES = [ "${pkgs.xfce.gvfs}/lib/gio/modules" ];

Does it matter whether the gio modules are taken from `xfce.gvfs` vs `gnome3.gvfs` or just `gvfs` ?  Just curious.
