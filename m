From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 00:56:51 +0000
Message-ID: <78060.rc368339130@nixpkgs.nixlore.dev>
In-Reply-To: <78060.rc368337047@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev> <78060.rc368337047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#discussion_r368339130
X-GitHub-Login: mkg20001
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

It's from cinnamon-common which is the root package

Circular dependency if we patch this properly?

```
maciej@mkg-lenovo:~/Projekte/nixpkgs$ readlink -f /usr/share/cinnamon/sounds/
/nix/store/k6plfqprqx4600cz7v623knflqkzqzdi-cinnamon-common-4.4.1/share/cinnamon/sounds
```

(also don't ask me about the dark magic that made /usr/share a thing xD)
