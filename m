From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-notification: init at 5.4
Date: Fri, 02 Dec 2016 14:35:02 +0000
Message-ID: <20855.rc90651225@nixpkgs.nixlore.dev>
In-Reply-To: <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
References: <20855@nixpkgs.nixlore.dev> <20855.patch.6295d387d09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20855#discussion_r90651225
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix b/pkgs/desktops/gnome-2/desktop/mail-notification/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    # copy icons
> +    #mkdir -p $out/share/icons/hicolor
> +    cp -r art/* $out/share/
> +
> +    # copy schemas
> +    mkdir -p $out/etc/gconf/schemas/
> +    #GCONF_CONFIG_SOURCE="xml:merged:${gnome2.GConf}/etc/gconf/gconf.xml.defaults" ${gnome2.GConf}/bin/gconftool-2 --makefile-install-rule data/mail-notification.schemas.in.in

is this a debug leftover?
