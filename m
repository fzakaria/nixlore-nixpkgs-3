From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Mon, 20 Jan 2020 01:50:48 +0000
Message-ID: <77979.rc368344561@nixpkgs.nixlore.dev>
In-Reply-To: <77979.rc368343447@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev> <77979.rc368343447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368344561
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch b/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
> @@ -0,0 +1,34 @@
> [...]
> + )
> +
> +@@ -76,7 +76,7 @@ if meson.version().version_compare('>=0.41.0')
> +     requires: [ 'gio-2.0', 'glib-2.0', 'gtk+-3.0' ],
> +     libraries: nemo_extension_lib,
> +     subdirs: 'nemo',
> +-    variables: 'extensiondir=${libdir}/@0@/@1@'.format('nemo', 'extensions-3.0'),
> ++    variables: 'extensiondir=/run/current-system/sw/lib/@0@/@1@'.format('nemo', 'extensions-3.0'),

So installed extensions I guess will get linked at `/run/current-system/sw/lib/nemo/extensions-3.0` and NixOS will link things at `lib`.

It's very popularized within nixos to patch file managers with extensions like
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/xfce/core/thunar/thunarx_plugins_directory.patch

so we can set which directory to load extensions from via an environment variable.
And as you've mentioned, we'd use the `symlinkJoin` wrapper 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/xfce/core/thunar/wrapper.nix

and some glue in the nixos module
https://github.com/NixOS/nixpkgs/blob/a65f338ccbd679c1d9f6886d17758d99c80cd938/nixos/modules/services/x11/desktop-managers/xfce.nix#L45
