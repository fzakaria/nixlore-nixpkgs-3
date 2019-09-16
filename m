From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 16 Sep 2019 14:49:28 +0000
Message-ID: <68608.rc324718748@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r324718748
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

Maybe something like this:

```patch
--- a/src/meson.build
+++ b/src/meson.build
@@ -710,7 +710,7 @@
     'backends/meta-profiler.h',
   ]
 
-  dbus_interfaces_dir = join_paths(datadir, 'dbus-1', 'interfaces')
+  dbus_interfaces_dir = join_paths(sysprof_dep.get_pkgconfig_variable('datadir'), 'dbus-1', 'interfaces')
   sysprof3_dbus_file = join_paths(dbus_interfaces_dir, 'org.gnome.Sysprof3.Profiler.xml')
 
   dbus_sysprof3_profiler_built_sources = gnome.gdbus_codegen('meta-dbus-sysprof3-profiler',
```
