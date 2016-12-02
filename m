From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-notification: init at 5.4
Date: Fri, 02 Dec 2016 14:36:38 +0000
Message-ID: <20855.rc90651524@nixpkgs.nixlore.dev>
In-Reply-To: <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
References: <20855@nixpkgs.nixlore.dev> <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20855#discussion_r90651524
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix b/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    repo = "mail-notification";
> +    sha256 = "1slb7gajn30vdaq0hf5rikwdly1npmg1cf83hpjs82xd98knl13d";
> +  };
> +
> +   buildInputs = [ pkgconfig glib dbus_glib gmime libnotify libgnome_keyring openssl cyrus_sasl gnonlin sylpheed gob2 gettext intltool gnome2.GConf gnome2.libgnomeui dbus_glib gmime libnotify gnome2.gnome_keyring gnome2.scrollkeeper libxml2 gnome2.gnome_icon_theme hicolor_icon_theme tango-icon-theme ];
> +
> +  prePatch = ''
> +    sed -i  -e '/jb_rule_set_install_message/d' -e '/jb_rule_add_install_command/d' jbsrc/jb.c || die

Where does `die()` come from? I'd expect `set -e` in the generic setup script would be sufficient, is it not?
