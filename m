From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Mon, 30 Mar 2026 08:40:15 +0000
Message-ID: <445146.rc3008363868@nixpkgs.nixlore.dev>
In-Reply-To: <445146.patch.80941902495d@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev> <445146.patch.80941902495d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#discussion_r3008363868
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260330084015.yOHAaEn_QqRCrKMNdSj4aAWeT23XAR-XqM_l7LxpziA@z>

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

Do we need to set these globally?
At a glance, it seems like setting them for `systemd.services."systemd-localed".environment` would be enough, though I could be wrong
