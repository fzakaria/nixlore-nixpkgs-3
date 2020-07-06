From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Mon, 06 Jul 2020 15:54:55 +0000
Message-ID: <84542.rc450319488@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc450308460@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc450308460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r450319488
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kde-gtk-config/default.nix b/pkgs/desktops/plasma-5/kde-gtk-config/default.nix
> @@ -13,7 +13,6 @@ mkDerivation {
>      ki18n kio glib gtk2 gtk3 karchive kcmutils kconfigwidgets kiconthemes
>      knewstuff gsettings-desktop-schemas
>    ];
> -  patches = [ ./patches/follow-symlinks.patch ./patches/gsettings.patch ];

As I recall, the patches mainly affected the code for the settings menu. The code that needs to be patched has probably moved to `systemsettings`. I guess we may _also_ need to patch the `kded` module, but I can't imagine what that module is actually doing: setting the GTK theme is a matter of writing a few static files, so I don't know why we need a running daemon to do that.
