From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 07 Dec 2019 19:26:07 +0000
Message-ID: <75138.rc355139208@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355139208
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  postPatch = ''
> +    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
> +
> +    patchShebangs schemas/meson_install_schemas.py
> +
> +    chmod +x libxapp/g-codegen.py
> +    patchShebangs /build/source/libxapp/g-codegen.py

https://github.com/linuxmint/xapps/blob/d361d9cf357fade59b4bb68df2dcb2c0c39f90e1/libxapp/g-codegen.py i already executable.

```
    # patchShebangs requires executable file
    chmod +x schemas/meson_install_schemas.py

    patchShebangs \
      libxapp/g-codegen.py \
      schemas/meson_install_schemas.py
```
