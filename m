From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx service: add QT_PLUGIN_PATH to env
Date: Sun, 21 May 2017 07:56:32 +0000
Message-ID: <25951.rc117625925@nixpkgs.nixlore.dev>
In-Reply-To: <25951.patch.b9aab57833a0@nixpkgs.nixlore.dev>
References: <25951@nixpkgs.nixlore.dev> <25951.patch.b9aab57833a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25951#discussion_r117625925
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx.nix b/nixos/modules/i18n/input-method/fcitx.nix
> @@ -34,10 +34,12 @@ in
> [...]
>      environment.variables = {
> -      GTK_IM_MODULE = "fcitx";
> -      QT_IM_MODULE  = "fcitx";
> -      XMODIFIERS    = "@im=fcitx";
> +      GTK_IM_MODULE  = "fcitx";
> +      QT_IM_MODULE   = "fcitx";
> +      XMODIFIERS     = "@im=fcitx";
> +      QT_PLUGIN_PATH = "${fcitxPackage}/lib/qt5/plugins";

So this environment variable never get overridden by someone else?

```
$ echo $QT_PLUGIN_PATH
/etc/per-user-pkgs/joerg/lib/qt4/plugins:/etc/per-user-pkgs/joerg/lib/kde4/plugins:/home/joerg/.nix-profile/lib/qt4/plugins:/home/joerg/.nix-profile/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
```
