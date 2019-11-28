From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 21:36:20 +0000
Message-ID: <74242.rc351930507@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.5b8e515add8e@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.5b8e515add8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351930507
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  configureFlags = [ "--enable-systemd" ];
> +
> +  postPatch = ''
> +    chmod +x data/meson_install_schemas.py # patchShebangs requires executable file
> +    patchShebangs data/meson_install_schemas.py
> +
> +    substituteInPlace cinnamon-session/meson.build \
> +      --replace "# elogind" "dbus_glib"

Apparently they're completely ported to gdbus https://github.com/linuxmint/cinnamon-session/commit/16371b437e7bb98610bca2c814d43491a5d65173, but I think there's one they missed https://github.com/linuxmint/cinnamon-session/blob/master/cinnamon-session/csm-util.c#L35.
