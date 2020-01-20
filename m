From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Mon, 20 Jan 2020 01:52:02 +0000
Message-ID: <77979.rc368344706@nixpkgs.nixlore.dev>
In-Reply-To: <77979.rc368343447@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev> <77979.rc368343447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368344706
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch b/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
> @@ -0,0 +1,34 @@
> [...]
> + )
> +
> +@@ -76,7 +76,7 @@ if meson.version().version_compare('>=0.41.0')
> +     requires: [ 'gio-2.0', 'glib-2.0', 'gtk+-3.0' ],
> +     libraries: nemo_extension_lib,
> +     subdirs: 'nemo',
> +-    variables: 'extensiondir=${libdir}/@0@/@1@'.format('nemo', 'extensions-3.0'),
> ++    variables: 'extensiondir=/run/current-system/sw/lib/@0@/@1@'.format('nemo', 'extensions-3.0'),

I happen to really like the above ^, but patching the extension loading core isn't for everybody and could be risky. How many extensions are there in the nemo ecosystem?
