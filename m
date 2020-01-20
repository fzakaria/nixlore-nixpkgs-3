From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 01:02:16 +0000
Message-ID: <78060.rc368339575@nixpkgs.nixlore.dev>
In-Reply-To: <78060.rc368337047@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev> <78060.rc368337047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#discussion_r368339575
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

> It's from cinnamon-common which is the root package

Do you mean it's at the top of the dependency tree?
If so then it shouldn't be an issue, but if `ciinnamon-common` depends on `cinnamon-desktop` it will be circular, and we'd have to ask cinnamon to ship those files somewhere else.
