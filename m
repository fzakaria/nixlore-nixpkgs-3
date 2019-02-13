From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-documents: 3.30.0 -> 3.30.1
Date: Wed, 13 Feb 2019 07:13:21 +0000
Message-ID: <55611.rc256269943@nixpkgs.nixlore.dev>
In-Reply-To: <55611.rc255827472@nixpkgs.nixlore.dev>
References: <55611@nixpkgs.nixlore.dev> <55611.rc255827472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55611#discussion_r256269943
X-GitHub-Login: jtojnar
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

The information about what each build type does is [pretty scattered](https://github.com/mesonbuild/meson/search?utf8=%E2%9C%93&q=Release+debugoptimized&type=) and I am not sure which flags we would need to set using plain. We would probably need to define them in the cross file https://mesonbuild.com/Running-Meson.html#environment-variables
@Ericson2314 might be a better person to tackle this
