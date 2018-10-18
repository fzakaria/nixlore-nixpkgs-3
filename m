From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 00:13:20 +0000
Message-ID: <48637.rc226134517@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226134517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/elementary-greeter/01-sbin-bin.patch b/pkgs/desktops/elementary/elementary-greeter/01-sbin-bin.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/src/meson.build
> ++++ b/src/meson.build
> +@@ -9,7 +9,7 @@ config_header = configure_file (
> +     output: 'config.vala',
> +     configuration: conf_data
> + )
> +-install_path = join_paths(get_option('prefix'), 'sbin')
> ++install_path = join_paths(get_option('prefix'), 'bin')

This should be `join_paths(get_option('prefix'), get_option('sbindir'))` upstream. Available since meson 0.37.
