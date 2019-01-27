From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Sun, 27 Jan 2019 14:54:32 +0000
Message-ID: <54627.rc251240400@nixpkgs.nixlore.dev>
In-Reply-To: <54627@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r251240400
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/sysconfdir.patch b/pkgs/applications/misc/waybar/sysconfdir.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 9bf5c43..fa8bdbd 100644
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -128,7 +128,7 @@ executable(
> + install_data(
> +     './resources/config',
> +     './resources/style.css',
> +-    install_dir: join_paths(get_option('out'), 'etc/xdg/waybar')

This is actually correct and we would want [more applications](https://github.com/hughsie/fwupd/pull/824) to do this.

You should add `"-Dout=${placeholder "out"}"` and `"--sysconfdir=/etc"` to `mesonFlags`.
