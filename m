From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Mon, 30 Mar 2026 14:22:11 +0000
Message-ID: <445146.rc3010150603@nixpkgs.nixlore.dev>
In-Reply-To: <445146.rc3008363868@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev> <445146.rc3008363868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#discussion_r3010150603
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260330142211.CGFs-gjgzzTeIb4InkqUQ__NoJ5byGrtdzRsjixpGQ0@z>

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

Yes, the CLI tools for example localectl read them directly from the local environment to show the available locales
