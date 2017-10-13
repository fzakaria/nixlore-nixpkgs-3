From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Fri, 13 Oct 2017 05:20:36 +0000
Message-ID: <30352.rc144467833@nixpkgs.nixlore.dev>
In-Reply-To: <30352@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r144467833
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

I think we just want `install_dir` to be `join_paths(get_variable('devdoc'), get_option('datadir'), 'devhelp', 'books')` or something. Changing the `output` or `command` is not necessary.

You should also add `outputs = [ "out" "devdoc" ];` to the Nix expression for the derivation to be multi-output.
