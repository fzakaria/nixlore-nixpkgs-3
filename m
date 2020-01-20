From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 00:31:38 +0000
Message-ID: <78060.rc368337047@nixpkgs.nixlore.dev>
In-Reply-To: <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev> <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#discussion_r368337047
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    intltool
> +    pkgconfig
> +  ];
> +
> +  postPatch = ''
> +    chmod +x install-scripts/meson_install_schemas.py # patchShebangs requires executable file
> +    patchShebangs install-scripts/meson_install_schemas.py
> +    sed "s|/usr/share|/run/current-system/sw/share|g" -i ./schemas/*

We should try to hardcode these paths into the schemas from which package they come from.
I'm seeing
* https://github.com/linuxmint/cinnamon-desktop/blob/b823080f53b3b32afb0e0956ba2a23e2644c06e3/schemas/org.cinnamon.desktop.a11y.keyboard.gschema.xml.in.in#L114
* https://github.com/linuxmint/cinnamon-desktop/blob/b823080f53b3b32afb0e0956ba2a23e2644c06e3/schemas/org.cinnamon.desktop.wm.preferences.gschema.xml.in.in#L302

I'm not sure what package these sounds come from, so I guess you can leave them unpatched and fix them when you add the package. (guessing cinnamon-sounds?)
