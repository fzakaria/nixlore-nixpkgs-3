From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Tue, 31 Mar 2026 19:19:05 +0000
Message-ID: <445146.rc3017847045@nixpkgs.nixlore.dev>
In-Reply-To: <445146.rc3008363868@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev> <445146.rc3008363868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#discussion_r3017847045
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260331191905.SuDxsaNcaAr8o5sFBAvspOH8DxsZfwvn4ZS_bCxyA-0@z>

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

Haven't yet tested on v260.1 and `localectl list-locales` but on v259 with `localectl list-keymaps` this doesn't work:

```
[root@nixos:~]# systemctl cat systemd-localed | grep SYSTEMD_
Environment=SYSTEMD_SLEEP_FREEZE_USER_SESSIONS=0
Environment="SYSTEMD_KEYMAP_DIRECTORIES=/etc/kbd/keymaps"
Environment="SYSTEMD_LOCALE_DIRECTORY=/run/current-system/sw/lib/locale"
Environment="SYSTEMD_XKB_DIRECTORY=/etc/X11/xkb"

[root@nixos:~]# localectl list-keymaps
Failed to read list of keymaps: No such file or directory

[root@nixos:~]# SYSTEMD_XKB_DIRECTORY=/etc/X11/xkb SYSTEMD_KEYMAP_DIRECTORIES=/etc/kbd/keymaps localectl list-keymaps
3l
ANSI-dvorak
adnw
amiga-de
amiga-us
apple-a1048-sv
...
```
