From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 16 Sep 2019 16:01:06 +0000
Message-ID: <68608.rc324756830@nixpkgs.nixlore.dev>
In-Reply-To: <68608.rc324718748@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.rc324718748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r324756830
X-GitHub-Login: jtojnar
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

`get_option('datadir')` will probably return absolute path, since we are using multiple outputs.
