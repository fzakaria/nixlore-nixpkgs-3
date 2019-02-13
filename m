From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-documents: 3.30.0 -> 3.30.1
Date: Wed, 13 Feb 2019 13:50:17 +0000
Message-ID: <55611.rc256402261@nixpkgs.nixlore.dev>
In-Reply-To: <55611.rc255827472@nixpkgs.nixlore.dev>
References: <55611@nixpkgs.nixlore.dev> <55611.rc255827472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55611#discussion_r256402261
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch b/pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch
> @@ -0,0 +1,21 @@
> [...]
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -30,7 +30,7 @@ documents_pkglibdir = join_paths(documents_libdir, meson.project_name())
> +
> + documents_schemadir = join_paths(documents_datadir, 'glib-2.0', 'schemas')
> +
> +-if not get_option('buildtype').contains('plain')
> ++if not get_option('no_network')

> GNOME Documents probably should not rely on this though and use meson subprojects instead: https://mesonbuild.com/Subprojects.html#download-subprojects

Actually, I don't think that would do what they want, since it would just fetch it from the submodule's commit and not the latest.

perhaps they could do https://github.com/mesonbuild/meson/blob/master/docs/markdown/Wrap-dependency-system-manual.md#wrap-git
