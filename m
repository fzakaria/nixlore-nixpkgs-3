From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Gnome updates staging
Date: Sun, 23 Feb 2020 00:17:11 +0000
Message-ID: <80594.rc382951915@nixpkgs.nixlore.dev>
In-Reply-To: <80594.patch.4ac9af7bd346@nixpkgs.nixlore.dev>
References: <80594@nixpkgs.nixlore.dev> <80594.patch.4ac9af7bd346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80594#discussion_r382951915
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/split-dev-programs.patch b/pkgs/development/libraries/glib/split-dev-programs.patch
> @@ -12,15 +12,15 @@ index 121e9e6bb..b76fa0188 100644
> [...]
> -@@ -830,14 +830,15 @@ pkg.generate(libgio,
> +@@ -831,14 +831,15 @@ pkg.generate(libgio,
>     variables : ['datadir=' + join_paths('${prefix}', get_option('datadir')),
>                  'schemasdir=' + join_paths('${datadir}', schemas_subdir),
>                  'bindir=' + join_paths('${prefix}', get_option('bindir')),
>  +               'devbindir=' + get_option('devbindir'),
> -                'giomoduledir=' + giomodulesdir,
> +                'giomoduledir=' + pkgconfig_giomodulesdir,

The change here from upstream was doing a `join_paths('${prefix}...` on the `gio_module_dir` option, which we don't use [0](https://gitlab.gnome.org/GNOME/glib/commit/9f0fc744c6370eafc486ee302085daa7b6f968ba). They renamed the variable at the same time. Updated patch should be fine :+1:
