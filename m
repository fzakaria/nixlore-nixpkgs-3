From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Wed, 01 Apr 2026 08:39:23 +0000
Message-ID: <445146.rc3020645299@nixpkgs.nixlore.dev>
In-Reply-To: <445146.rc3008363868@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev> <445146.rc3008363868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#discussion_r3020645299
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260401083923.wDQKaNHTVmLnl9tslpos8iHC3HFdel5h5VMyCOA9r9o@z>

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

Good testing! Here's what I've found after digging through upstream code for a bit:
- `SYSTEMD_XKB_DIRECTORY` is looked up by `localectl` itself - https://github.com/systemd/systemd/blob/v260.1/src/locale/localectl.c#L298
- `SYSTEMD_KEYMAP_DIRECTORIES` is looked up by `shared/kbd-util.c` - https://github.com/systemd/systemd/blob/main/src/shared/kbd-util.c#L23
- `SYSTEMD_LOCALE_DIRECTORY` is looked up by `basic/locale-util.c` - https://github.com/systemd/systemd/blob/v260.1/src/basic/locale-util.c#L59

In my testing with v260, `SYSTEMD_LOCALE_DIRECTORY` could be set for `systemd-localed`, and `localectl list-locales` seemed to work. Would be good if someone else could confirm this.

Systemd docs [clearly state](https://github.com/systemd/systemd/blob/v260.1/docs/ENVIRONMENT.md?plain=1#L377) that all 3 of these vars should be applicable to both `localectl` and `systemd-localed`.
IMO this could be considered a bug in upstream docs, as, for example, `SYSTEMD_XKB_DIRECTORY` is clearly not used anywhere other than by `localectl` itself.

As for this usecase, it's likely we'll need to provide at least 2 of the 3 vars to `localectl` directly, one way or another.
To avoid global env vars, should we consider wrapping `localectl` with the necessary vars in https://github.com/NixOS/nixpkgs/blob/staging/pkgs/os-specific/linux/systemd/default.nix?
On the systemd module side, vars for the daemon may still be needed:
```nix
systemd.services."systemd-localed".environment = {
  SYSTEMD_KEYMAP_DIRECTORIES = "/etc/kbd/keymaps"; # seems to be needed
  SYSTEMD_LOCALE_DIRECTORY = "/run/current-system/sw/lib/locale"; # could probably be skipped if localectl has it set
};
```
