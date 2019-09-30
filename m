From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 30 Sep 2019 13:44:40 +0000
Message-ID: <68608.rc329584384@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r329584384
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/0001-build-use-get_pkgconfig_variable-for-sysprof-dbusdir.patch b/pkgs/desktops/gnome-3/core/mutter/0001-build-use-get_pkgconfig_variable-for-sysprof-dbusdir.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/src/meson.build
> ++++ b/src/meson.build
> +@@ -710,7 +710,7 @@ if have_profiler
> +     'backends/meta-profiler.h',
> +   ]
> +
> +-  dbus_interfaces_dir = join_paths(datadir, 'dbus-1', 'interfaces')
> ++  dbus_interfaces_dir = join_paths(sysprof_dep.get_pkgconfig_variable('prefix'), 'share', 'dbus-1', 'interfaces')

Switched to 'share' in case we set `datadir` in the future.
