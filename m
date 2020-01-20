From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Mon, 20 Jan 2020 01:30:48 +0000
Message-ID: <77979.rc368342468@nixpkgs.nixlore.dev>
In-Reply-To: <77979@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368342468
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch b/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
> @@ -0,0 +1,34 @@
> [...]
> +--- a/libnemo-extension/meson.build
> ++++ b/libnemo-extension/meson.build
> +@@ -64,7 +64,7 @@ gnome.generate_gir(nemo_extension_lib,
> +   namespace: 'Nemo',
> +   includes: [ 'Gtk-3.0', 'Gio-2.0', 'GLib-2.0', ],
> +   include_directories: [ rootInclude, ],
> +-  install_dir_typelib: join_paths(go_intr.get_pkgconfig_variable('libdir'), 'girepository-1.0'),
> ++  install_dir_typelib: join_paths(get_option('libdir'), 'girepository-1.0'),

so this is actually a compatibility issue that could be fixed with a PR to nemo. I think I could do this, it should be a pretty short patch.
