From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 16 Sep 2019 15:27:51 +0000
Message-ID: <68608.rc324739854@nixpkgs.nixlore.dev>
In-Reply-To: <68608.rc324718748@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.rc324718748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r324739854
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/0001-build-add-sysprof_dbus_inferfaces_dir-option.patch b/pkgs/desktops/gnome-3/core/mutter/0001-build-add-sysprof_dbus_inferfaces_dir-option.patch
> @@ -0,0 +1,52 @@
> [...]
> +     'backends/meta-profiler.h',
> +   ]
> +
> +-  dbus_interfaces_dir = join_paths(datadir, 'dbus-1', 'interfaces')
> ++  dbus_interfaces_dir = get_option('sysprof_dbus_interfaces_dir')
> ++
> ++  if dbus_interfaces_dir == ''
> ++    dbus_interfaces_dir = join_paths(datadir, 'dbus-1', 'interfaces')

Did https://github.com/NixOS/nixpkgs/pull/68608/commits/931aa0e5e2b9a4699a00abdee723dac0e0af8242, far to lazy to make sysprof idiomatic :smile:
