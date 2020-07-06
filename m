From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Mon, 06 Jul 2020 16:25:14 +0000
Message-ID: <84542.rc450338295@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc450308460@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc450308460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r450338295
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

I think the new code already follows symlinks, at least the only place where I can find something that looks similar to the code that was previously patched (plasma-desktop/kcms/style/gtkthemesmodel.cpp L. 154) uses QDir().entryList without passing QDir::NoSymlinks.
