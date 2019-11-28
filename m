From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 21:59:03 +0000
Message-ID: <74242.rc351933382@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc351930988@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc351930988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351933382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "1jrwjnrcmp5m9vlp42ql79bxic5nrs37kkgcvgyhvvvskvdwpyfw";
> +  };
> +
> +  /* Run-time dependency libelogind found: NO (tried pkgconfig and cmake)
> +  Run-time dependency libsystemd-login found: NO (tried pkgconfig and cmake)
> +  Run-time dependency libsystemd found: NO (tried pkgconfig and cmake) */
> +
> +  buildInputs = [ cinnamon-desktop cinnamon-settings-daemon dbus-glib docbook_xsl docbook_xml_dtd_412 glib gsettings_desktop_schemas gtk3 libcanberra libxslt makeWrapper pkgconfig python3 xapps xmlto xorg.xtrans xorg.libXtst gnome2.GConf systemd ];

Maybe add `nixpkgs.config.allowAliases = false;` to your `configuration.nix`, or `allowAliases = false;` to your `~/.config/nixpkgs/config.nix`.
