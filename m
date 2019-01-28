From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Mon, 28 Jan 2019 11:59:35 +0000
Message-ID: <54627.rc251385977@nixpkgs.nixlore.dev>
In-Reply-To: <54627.rc251240400@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.rc251240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r251385977
X-GitHub-Login: FlorianFranzen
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

Thanks for the hint. Why do I need ```"--sysconfdir=/etc"```? Unless the ```sysconfdir``` is passed by meson to the applications, settings this should not make a difference.
