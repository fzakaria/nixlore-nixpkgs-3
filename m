From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 23:54:49 +0000
Message-ID: <48637.rc226500328@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226486604@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226486604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226500328
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/elementary-settings-daemon/default.nix b/pkgs/desktops/elementary/elementary-settings-daemon/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    (fetchurl {
> +      url = "https://github.com/elementary/os-patches/raw/6975d1c254cb6ab913b8e2396877203aea8eaa65/debian/patches/elementary-dpms.patch";
> +      sha256 = "0kh508ppiv4nvkg30gmw85cljlfq1bvkzhvf1iaxw0snb0mwgsxi";
> +    })
> +  ];
> +
> +  # fatal error: gio/gunixfdlist.h: No such file or directory
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

This has been resolved in the latest version.
https://github.com/NixOS/nixpkgs/pull/45950/commits/ab2f2fc5b11a5d98412ad683ec4af607ca881c7f
https://gitlab.gnome.org/GNOME/gnome-settings-daemon/issues/16
