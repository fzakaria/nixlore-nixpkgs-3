From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Tue, 31 Mar 2026 12:38:10 +0000
Message-ID: <445146.rc3015631932@nixpkgs.nixlore.dev>
In-Reply-To: <445146.rc3008363868@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev> <445146.rc3008363868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#discussion_r3015631932
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260331123810.j54tKahiyS8jbo5D0Dkbl7NgKLX2CuWMwr0do9-grss@z>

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

As far as I'm aware, `localectl` simply talks to `systemd-localed`, so setting the vars there should be enough.
[Your patch in systemd upstream](https://github.com/systemd/systemd/commit/4afa6cf07a8ce3e281b2ae031e225835740294a9) also confirms that all 3 vars are applicable to both `localectl` and `systemd-localed`

To test this, I tried setting the following on top of systemd v260.1 (latest in staging atm):
```nix
  systemd.services."systemd-localed".environment = {
    SYSTEMD_LOCALE_DIRECTORY = "/run/current-system/sw/lib/locale";
  };
```

It worked like a charm for `localectl list-locales`

I didn't take your change in `nixos/modules/config/console.nix` into use, so `SYSTEMD_KEYMAP_DIRECTORIES` and `SYSTEMD_XKB_DIRECTORY` remained unset, but I'd wager those will work just the same.
