From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Tue, 31 Mar 2026 12:55:49 +0000
Message-ID: <445146.rc3015730568@nixpkgs.nixlore.dev>
In-Reply-To: <445146.rc3008363868@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev> <445146.rc3008363868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#discussion_r3015730568
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260331125549.D-lt38E4ZwV1TxGXqZ7VaOTKEDZ48rN55GajQ7a5_mM@z>

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -604,6 +600,12 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> +    environment.variables = {
> +      SYSTEMD_XKB_DIRECTORY = "/etc/X11/xkb";
> +      SYSTEMD_KEYMAP_DIRECTORIES = "/etc/kbd/keymaps";
> +      SYSTEMD_LOCALE_DIRECTORY = "/run/current-system/sw/lib/locale";
> +    };

Having to set env vars globally, system-wide is something we want to avoid as much as possible. So if it's sufficient to run specific daemons with these variables set, that's preferred.
