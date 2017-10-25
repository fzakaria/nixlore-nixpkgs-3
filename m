From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Wed, 25 Oct 2017 23:42:38 +0000
Message-ID: <30352.rc147015796@nixpkgs.nixlore.dev>
In-Reply-To: <30352.rc144467833@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev> <30352.rc144467833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r147015796
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/meson.patch b/pkgs/development/libraries/libhttpseverywhere/meson.patch
> @@ -0,0 +1,21 @@
> [...]
> +                    '--force', '--pkg', 'gee-0.8', '--pkg', 'json-glib-1.0', '--pkg', 'libarchive', '--pkg', 'libsoup-2.4'],
> +-                   output: 'devhelp',
> ++                   output: 'devdoc',
> +                    build_by_default: true)
> +-  install_subdir(meson.current_build_dir()+'/devhelp/httpseverywhere-'+api+'/httpseverywhere-'+api,
> +-                 install_dir: get_option('datadir')+'/devhelp/books')
> ++  install_subdir(meson.current_build_dir()+'/devdoc/httpseverywhere-'+api+'/httpseverywhere-'+api,
> ++                 install_dir: get_option('datadir')+'/devdoc/books')

Hmm, apparently meson does not offer access to env vars: https://github.com/mesonbuild/meson/issues/9

For now we should probably just add the `outputs` attribute and move `share/devhelp/books` to `$devdoc` in the [setup hook](https://github.com/NixOS/nixpkgs/blob/6bbc3a0b245ccf392a8ddbce41b372c17409f0e9/pkgs/build-support/setup-hooks/multiple-outputs.sh#L137).
