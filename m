From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Sat, 21 Oct 2017 14:52:38 +0000
Message-ID: <30352.rc146107186@nixpkgs.nixlore.dev>
In-Reply-To: <30352.rc144467833@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev> <30352.rc144467833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r146107186
X-GitHub-Login: sternenseemann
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

`get_variable` does not do, what we want here. There seems to be no possibility to access environment variables in meson, somehow. Any pointers or ideas?
