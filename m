From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-notification: init at 5.4
Date: Sat, 03 Dec 2016 11:18:41 +0000
Message-ID: <20855.rc90755481@nixpkgs.nixlore.dev>
In-Reply-To: <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
References: <20855@nixpkgs.nixlore.dev> <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20855#discussion_r90755481
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix b/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix
> @@ -15,17 +15,16 @@ stdenv.mkDerivation rec {
>     buildInputs = [ pkgconfig glib dbus_glib gmime libnotify libgnome_keyring openssl cyrus_sasl gnonlin sylpheed gob2 gettext intltool gnome2.GConf gnome2.libgnomeui dbus_glib gmime libnotify gnome2.gnome_keyring gnome2.scrollkeeper libxml2 gnome2.gnome_icon_theme hicolor_icon_theme tango-icon-theme ];
>  
>    prePatch = ''
> -    sed -i  -e '/jb_rule_set_install_message/d' -e '/jb_rule_add_install_command/d' jbsrc/jb.c || die
> +    set -e

`set -e` is already enabled by default
