From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Mon, 28 Jan 2019 12:13:10 +0000
Message-ID: <54627.rc251389922@nixpkgs.nixlore.dev>
In-Reply-To: <54627.rc251240400@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.rc251240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r251389922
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

Yup, in this case sysconfdir will probably have no effect, as they ~~use `g_get_system_data_dirs` to find the configuration~~ hard code the paths https://github.com/Alexays/Waybar/blob/b554094c7e7d47415f91f11cec5976b5d05b9ada/src/client.cpp#L79.
