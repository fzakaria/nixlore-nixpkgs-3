From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Mon, 06 Jul 2020 15:44:52 +0000
Message-ID: <84542.rc450312880@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc450308460@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc450308460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r450312880
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kde-gtk-config/default.nix b/pkgs/desktops/plasma-5/kde-gtk-config/default.nix
> @@ -13,7 +13,6 @@ mkDerivation {
>      ki18n kio glib gtk2 gtk3 karchive kcmutils kconfigwidgets kiconthemes
>      knewstuff gsettings-desktop-schemas
>    ];
> -  patches = [ ./patches/follow-symlinks.patch ./patches/gsettings.patch ];

Please refer to this comment on the state of gtk-config:

> I could use some help with the gtk config page.
> The plasma kde-gtk-config module was mostly rewritten from scratch. The menu was moved to the other Application Style code, and kde-gtk-config now only contains a kded plugin. If the settings menu detects that the kded kde-gtk-config module is loaded, it will show the settings page.
> I don't know how to figure out if the kded module has been loaded or where exactly the problem is, but the settings page is not shown.

So no, without patches it doesn't work, but since source was 100% replaced with new code upstream, the patches won't apply and can not be easily rewritten.
