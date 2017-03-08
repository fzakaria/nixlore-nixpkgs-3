From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt: fix qtsvg attribute
Date: Wed, 08 Mar 2017 02:41:41 +0000
Message-ID: <23588.rc104833077@nixpkgs.nixlore.dev>
In-Reply-To: <23588.rc104701280@nixpkgs.nixlore.dev>
References: <23588@nixpkgs.nixlore.dev> <23588.rc104701280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23588#discussion_r104833077
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
> @@ -71,7 +71,7 @@ let
>        pkgs.lxmenu-data
>        pkgs.menu-cache
>        pkgs.openbox # default window manager
> -      qt5.qtsvg # provides QT5 plugins for svg icons
> +      pkgs.qt5.qtsvg # provides QT5 plugins for svg icons

It does not work if `qtsvg` is used instead of `pkgs.qt5.qtsvg`:

```
$ nixos-rebuild build-vm -I nixpkgs=/alt/nixpkgs -I nixos-config=/alt/nixos/configuration.lxqt.nix
building Nix...
building the system configuration...
error: undefined variable ‘qtsvg’ at /alt/nixpkgs/pkgs/desktops/lxqt/default.nix:74:7
```
