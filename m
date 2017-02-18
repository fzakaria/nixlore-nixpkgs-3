From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-shell, gnome-tweak-tool: Don't propagate python
Date: Sat, 18 Feb 2017 11:51:16 +0000
Message-ID: <22937.rc101891490@nixpkgs.nixlore.dev>
In-Reply-To: <22937.patch.c83dfedaa26d@nixpkgs.nixlore.dev>
References: <22937@nixpkgs.nixlore.dev> <22937.patch.c83dfedaa26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22937#discussion_r101891490
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.22/misc/gnome-tweak-tool/default.nix b/pkgs/desktops/gnome-3/3.22/misc/gnome-tweak-tool/default.nix
> @@ -4,35 +4,25 @@
> [...]
>                    gdk_pixbuf gnome3.defaultIconTheme librsvg
>                    libnotify gnome3.gnome_shell
>                    libsoup gnome3.gnome_settings_daemon gnome3.nautilus
> -                  gnome3.gnome_desktop wrapGAppsHook ];
> -
> -  propagatedBuildInputs = [ python gobjectIntrospection ];
> +                  gnome3.gnome_desktop wrapGAppsHook
> +                  python2Packages.pygobject3.dev pythonEnv gobjectIntrospection ];

Extra `python2Packages.pygobject3.dev` is needed for `pygobject.h`:

```
nix-build -A python2Packages.pygobject3.dev

./result-dev
├── include
│   └── pygobject-3.0
│       └── pygobject.h
├── lib
│   └── pkgconfig
│       └── pygobject-3.0.pc

```
